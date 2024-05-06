From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Various python fixes ZHF-style.
Date: Mon, 06 May 2024 09:03:11 +0000
Message-ID: <309391.c2095506546@nixpkgs.nixlore.dev>
In-Reply-To: <309391@nixpkgs.nixlore.dev>
References: <309391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309391#issuecomment-2095506546
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 309391` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- piper-train
- piper-train.dist
- tts
- tts.dist

  8 packages failed to build:

- python311Packages.cartopy
- python311Packages.cartopy.dist
- python311Packages.glueviz
- python311Packages.glueviz.dist
- python312Packages.cartopy
- python312Packages.cartopy.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist

  83 packages built:

- ledfx
- ledfx.dist
- pianotrans
- pianotrans.dist
- pitivi
- pretix
- pretix.dist
- python311Packages.asteroid-filterbanks
- python311Packages.asteroid-filterbanks.dist
- python311Packages.coffea
- python311Packages.coffea.dist
- python311Packages.colorcet
- python311Packages.colorcet.dist
- python311Packages.dask-awkward
- python311Packages.dask-awkward.dist
- python311Packages.datashader
- python311Packages.datashader.dist
- python311Packages.faster-fifo
- python311Packages.faster-fifo.dist
- python311Packages.hist
- python311Packages.hist.dist
- python311Packages.holoviews
- python311Packages.holoviews.dist
- python311Packages.hvplot
- python311Packages.hvplot.dist
- python311Packages.intake
- python311Packages.intake.dist
- python311Packages.librosa
- python311Packages.librosa.dist
- python311Packages.mpl-scatter-density
- python311Packages.mpl-scatter-density.dist
- python311Packages.mplhep
- python311Packages.mplhep.dist
- python311Packages.nbsmoke
- python311Packages.nbsmoke.dist
- python311Packages.paypal-checkout-serversdk
- python311Packages.paypal-checkout-serversdk.dist
- python311Packages.paypalhttp
- python311Packages.paypalhttp.dist
- python311Packages.piano-transcription-inference
- python311Packages.piano-transcription-inference.dist
- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python311Packages.pytest-mpl
- python311Packages.pytest-mpl.dist
- python311Packages.samplerate
- python311Packages.samplerate.dist
- python311Packages.tinygrad
- python311Packages.tinygrad.dist
- python311Packages.torch-audiomentations
- python311Packages.torch-audiomentations.dist
- python311Packages.torchlibrosa
- python311Packages.torchlibrosa.dist
- python312Packages.asteroid-filterbanks
- python312Packages.asteroid-filterbanks.dist
- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.dask-awkward
- python312Packages.dask-awkward.dist
- python312Packages.faster-fifo
- python312Packages.faster-fifo.dist
- python312Packages.hist
- python312Packages.hist.dist
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.mpl-scatter-density
- python312Packages.mpl-scatter-density.dist
- python312Packages.mplhep
- python312Packages.mplhep.dist
- python312Packages.paypal-checkout-serversdk
- python312Packages.paypal-checkout-serversdk.dist
- python312Packages.paypalhttp
- python312Packages.paypalhttp.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.pytest-mpl
- python312Packages.pytest-mpl.dist
- python312Packages.samplerate
- python312Packages.samplerate.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
