From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swig4: 4.0.2 -> 4.2.1
Date: Mon, 10 Jun 2024 01:57:36 +0000
Message-ID: <277049.c2157043891@nixpkgs.nixlore.dev>
In-Reply-To: <277049@nixpkgs.nixlore.dev>
References: <277049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277049#issuecomment-2157043891
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 277049` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  38 packages marked as broken and skipped:

- faissWithCuda
- faissWithCuda.demos
- intensity-normalization
- intensity-normalization.dist
- kicad
- kicad-small
- kicad-testing
- kicad-testing-small
- kicad-unstable
- kicad-unstable-small
- python311Packages.intensity-normalization
- python311Packages.intensity-normalization.dist
- python311Packages.medpy
- python311Packages.medpy.dist
- python311Packages.pdbfixer
- python311Packages.pdbfixer.dist
- python311Packages.pydicom-seg
- python311Packages.pydicom-seg.dist
- python311Packages.pymedio
- python311Packages.pymedio.dist
- python311Packages.pyradiomics
- python311Packages.pyradiomics.dist
- python311Packages.torchio
- python311Packages.torchio.dist
- python312Packages.enamlx
- python312Packages.enamlx.dist
- python312Packages.medpy
- python312Packages.medpy.dist
- python312Packages.pdbfixer
- python312Packages.pdbfixer.dist
- python312Packages.pydicom-seg
- python312Packages.pydicom-seg.dist
- python312Packages.pymedio
- python312Packages.pymedio.dist
- python312Packages.pyradiomics
- python312Packages.pyradiomics.dist
- python312Packages.torchio
- python312Packages.torchio.dist

  22 packages failed to build:

- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- or-tools
- or-tools.python (python311Packages.ortools ,python311Packages.ortools.python)
- python311Packages.dicom2nifti
- python311Packages.dicom2nifti.dist
- python311Packages.gdcm
- python311Packages.kicad
- python311Packages.pcbnewtransition
- python311Packages.pcbnewtransition.dist
- python312Packages.autofaiss
- python312Packages.autofaiss.dist
- python312Packages.dicom2nifti
- python312Packages.dicom2nifti.dist
- python312Packages.gdcm
- python312Packages.ortools (python312Packages.ortools.python)
- python312Packages.pytorch-metric-learning
- python312Packages.pytorch-metric-learning.dist
- python312Packages.txtai
- python312Packages.txtai.dist

  24 packages built:

- faiss (python311Packages.faiss)
- faiss.demos (python311Packages.faiss.demos)
- inkcut
- inkcut.dist
- lldb_18 (llvmPackages_18.lldb)
- lldb_18.dev (llvmPackages_18.lldb.dev)
- lldb_18.lib (llvmPackages_18.lldb.lib)
- llvmPackages_18.lldb-manpages
- python311Packages.autofaiss
- python311Packages.autofaiss.dist
- python311Packages.enamlx
- python311Packages.enamlx.dist
- python311Packages.pyannote-audio
- python311Packages.pyannote-audio.dist
- python311Packages.pythonocc-core
- python311Packages.pytorch-metric-learning
- python311Packages.pytorch-metric-learning.dist
- python311Packages.txtai
- python311Packages.txtai.dist
- python312Packages.faiss
- python312Packages.faiss.demos
- python312Packages.pythonocc-core
- sqlite-vss
- swig4
