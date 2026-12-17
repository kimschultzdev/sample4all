# sample4all

A small, portable sampler engine for drum kits and pitched instruments:
10 drum kits and 4 instruments, all sounds generated in code (no sample files
needed). Two files, `src/sample4all.h` and `src/sample4all.c`, C11 + libm, no
other dependencies. Used by [daw4all](https://kimschultz.com.br).

By **Kim Schultz** · @kimschultz.jpg · kimschultz.com.br · GPL-3.0-or-later.
Version 1.0.

## Build and test

```sh
make test
```

## Host contract

1. Call sa_init once before starting audio. The shared bank contains original drum hits and four pitched sources at 24 kHz. The first three
   presets are kits. Divide each of the eight preset macro values by 127.
2. For drums, map a MIDI note through sa_pad and skip an unmapped result.
   For pitched presets use pad zero. MIDI note 60 plays at the source rate.
   Use sa_factory or supply a borrowed SaSource with mono or interleaved
   stereo float PCM and its sample rate. The voice produces mono output.
3. Allocate SaVoice objects in the host. Call sa_start on note-on, then
   sa_next once per output sample until it returns zero. Keep the exact
   source alive and unchanged until playback finishes. For mutually
   exclusive hats call sa_choke on older hat voices in that channel,
   passing the delay in output frames before the new hit.
4. The host applies ADSR, ignores note-off in SA_SHOT, releases SA_GATE
   and SA_LOOP on note-off and handles voice stealing. Looping repeats
   the selected range. Tone and gain stay live. The other controls latch
   on each attack. Use an output limiter when mixing multiple voices.

The host supplies audio and controller drivers, decoding, the override
table per preset and pad, envelopes, voice allocation, mixing, UI and
project storage. In daw4all these live in its synth, song, audio, edit and UI code; any other
app can supply its own.

## The 4all family

| Project | What it is |
|--|--|
| [decks4all](https://github.com/kimschultzdev/decks4all) | DJ app |
| [daw4all](https://github.com/kimschultzdev/daw4all) | DAW, with the three engines below built in |
| [seq4all](https://github.com/kimschultzdev/seq4all) | MIDI sequencer engine and app (GEN in daw4all) |
| [wave4all](https://github.com/kimschultzdev/wave4all) | wavetable synth engine and app (WAVE in daw4all) |
| [sample4all](https://github.com/kimschultzdev/sample4all) | sampler engine (drum kits and instruments in daw4all) |

daw4all builds in a copy of this engine. A new version reaches daw4all users with the next
daw4all release (`make sync` in daw4all copies it).

Contributions: [CONTRIBUTING.md](CONTRIBUTING.md) · third-party code: [THIRD_PARTY.md](THIRD_PARTY.md)
