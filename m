From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {yoda,lhapdf,fastnlo-toolkit}: fix and enable strictDeps
Date: Thu, 19 Dec 2024 23:27:57 +0000
Message-ID: <366449.c2555949512@nixpkgs.nixlore.dev>
In-Reply-To: <366449@nixpkgs.nixlore.dev>
References: <366449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366449#issuecomment-2555949512
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 366449` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python311Packages.fastnlo-toolkit
- python312Packages.fastnlo-toolkit

  21 packages built:

- apfel
- apfelgrid
- applgrid
- fastnlo-toolkit
- herwig
- lhapdf (python312Packages.lhapdf)
- mcfm
- nnpdf (python312Packages.nnpdf)
- professor
- pythia
- python311Packages.lhapdf
- python311Packages.nnpdf
- python311Packages.rivet
- python311Packages.yoda
- rivet (python312Packages.rivet)
- yoda (python312Packages.yoda)
- sacrifice
- sherpa
- thepeg
- xfitter
- yoda-with-root
