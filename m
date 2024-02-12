From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swig4: 4.0.2 -> 4.2.1
Date: Mon, 12 Feb 2024 00:21:23 +0000
Message-ID: <277049.c1937929622@nixpkgs.nixlore.dev>
In-Reply-To: <277049@nixpkgs.nixlore.dev>
References: <277049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277049#issuecomment-1937929622
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 277049` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages marked as broken and skipped:

- python312Packages.autofaiss
- python312Packages.autofaiss.dist
- python312Packages.faiss
- python312Packages.faiss.demos
- python312Packages.kicad
- python312Packages.ortools
- python312Packages.ortools.python
- python312Packages.pcbnew-transition
- python312Packages.pcbnew-transition.dist
- python312Packages.pydicom-seg
- python312Packages.pydicom-seg.dist
- python312Packages.pyradiomics
- python312Packages.pyradiomics.dist

  25 packages failed to build:

- faiss (python311Packages.faiss)
- faiss.demos (python311Packages.faiss.demos)
- faissWithCuda
- faissWithCuda.demos
- kicad-unstable
- kicad-unstable-small
- obs-studio-plugins.advanced-scene-switcher
- openroad
- or-tools
- or-tools.python (python311Packages.ortools ,python311Packages.ortools.python)
- python311Packages.autofaiss
- python311Packages.autofaiss.dist
- python311Packages.dicom2nifti
- python311Packages.dicom2nifti.dist
- python311Packages.gdcm
- python311Packages.pdbfixer
- python311Packages.pdbfixer.dist
- python311Packages.pytorch-metric-learning
- python311Packages.pytorch-metric-learning.dist
- python311Packages.txtai
- python311Packages.txtai.dist
- python312Packages.gdcm
- python312Packages.pdbfixer
- python312Packages.pdbfixer.dist
- sqlite-vss

  75 packages built:

- grap
- inkcut
- inkcut.dist
- inkscape-extensions.inkcut
- intensity-normalization (python311Packages.intensity-normalization)
- intensity-normalization.dist (python311Packages.intensity-normalization.dist)
- kicad
- kicad-small
- kicad-testing
- kicad-testing-small
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- obs-studio
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-hyperion
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-nvfbc
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-rgb-levels-filter
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-webkitgtk
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.waveform
- obs-studio-plugins.wlrobs
- openmm
- python311Packages.enamlx
- python311Packages.enamlx.dist
- python311Packages.kicad
- python311Packages.openmm
- python311Packages.pcbnew-transition
- python311Packages.pcbnew-transition.dist
- python311Packages.pydicom-seg
- python311Packages.pydicom-seg.dist
- python311Packages.pymedio
- python311Packages.pymedio.dist
- python311Packages.pyradiomics
- python311Packages.pyradiomics.dist
- python311Packages.pythonocc-core
- python311Packages.simpleitk
- python311Packages.simpleitk.dist
- python311Packages.torchio
- python311Packages.torchio.dist
- python312Packages.openmm
- python312Packages.pythonocc-core
- python312Packages.simpleitk
- python312Packages.simpleitk.dist
- simpleitk
- swig4

Hydra `502`s atm, so can't check if the failures are expected

EDIT: i built the `build.nix` from nixpkgs-review after reverting the changes by this pr on the local checkout. These don't build on master:

* /nix/store/wnkffghw59zy8jv5fnn95lhy0rp1h76k-kicad-unstable-e0d4cf2d5b.drv
* /nix/store/vdvsvgs402pkyv0ixnk46xfi8m0w8hrl-kicad-unstable-small-e0d4cf2d5b.drv
* /nix/store/sg2jfx3fk2hbhw5a0rmsd15wjmhnpzpp-kicad-base-e0d4cf2d5b.drv
* /nix/store/qmkjj6rdmbf5l73p3m0k8h2f083hp6xi-python3.12-pdbfixer-1.9.drv
* /nix/store/vy1pza24sb5pqf8pwva0xa8mbsccfy86-python3.11-pdbfixer-1.9.drv
* /nix/store/22ijm0q75sns416nfnsd3yj7s2wi5ly8-libremidi-4.2.4.drv
* /nix/store/22ijm0q75sns416nfnsd3yj7s2wi5ly8-libremidi-4.2.4.drv
