From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swig4: 4.0.2 -> 4.2.1
Date: Tue, 23 Jan 2024 01:28:03 +0000
Message-ID: <277049.c1905127634@nixpkgs.nixlore.dev>
In-Reply-To: <277049@nixpkgs.nixlore.dev>
References: <277049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277049#issuecomment-1905127634
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 277049` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  30 packages failed to build:

- faissWithCuda
- faissWithCuda.demos
- kicad-unstable
- kicad-unstable-small
- obs-studio-plugins.obs-backgroundremoval
- openroad
- or-tools
- or-tools.python (python311Packages.ortools ,python311Packages.ortools.python)
- python310Packages.dicom2nifti
- python310Packages.dicom2nifti.dist
- python310Packages.gdcm
- python310Packages.intensity-normalization
- python310Packages.intensity-normalization.dist
- python310Packages.kicad
- python310Packages.ortools (python310Packages.ortools.python)
- python310Packages.pcbnew-transition
- python310Packages.pcbnew-transition.dist
- python310Packages.pdbfixer
- python310Packages.pdbfixer.dist
- python310Packages.pytorch-metric-learning
- python310Packages.pytorch-metric-learning.dist
- python310Packages.torchio
- python310Packages.torchio.dist
- python310Packages.txtai
- python310Packages.txtai.dist
- python311Packages.dicom2nifti
- python311Packages.dicom2nifti.dist
- python311Packages.gdcm
- python311Packages.pdbfixer
- python311Packages.pdbfixer.dist

  91 packages built:

- faiss (python311Packages.faiss)
- faiss.demos (python311Packages.faiss.demos)
- grap
- inkcut
- inkcut.dist
- inkscape-extensions.inkcut
- intensity-normalization (python311Packages.intensity-normalization)
- intensity-normalization.dist (python311Packages.intensity-normalization.dist)
- kicad
- kicad-small
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-command-source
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
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.waveform
- obs-studio-plugins.wlrobs
- openmm
- python310Packages.autofaiss
- python310Packages.autofaiss.dist
- python310Packages.enamlx
- python310Packages.enamlx.dist
- python310Packages.faiss
- python310Packages.faiss.demos
- python310Packages.openmm
- python310Packages.pydicom-seg
- python310Packages.pydicom-seg.dist
- python310Packages.pymedio
- python310Packages.pymedio.dist
- python310Packages.pyradiomics
- python310Packages.pyradiomics.dist
- python310Packages.pythonocc-core
- python310Packages.simpleitk
- python310Packages.simpleitk.dist
- python311Packages.autofaiss
- python311Packages.autofaiss.dist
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
- python311Packages.pytorch-metric-learning
- python311Packages.pytorch-metric-learning.dist
- python311Packages.simpleitk
- python311Packages.simpleitk.dist
- python311Packages.torchio
- python311Packages.torchio.dist
- python311Packages.txtai
- python311Packages.txtai.dist
- simpleitk
- swig4

non-empty logs https://gist.github.com/pbsds/b5a614c1cd6f8431899b837a2b94d704
