From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nibabel: unbreak by disabling test requiring `distutils`
Date: Sat, 13 Apr 2024 13:22:58 +0000
Message-ID: <301089.c2053645627@nixpkgs.nixlore.dev>
In-Reply-To: <301089@nixpkgs.nixlore.dev>
References: <301089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301089#issuecomment-2053645627
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 301089` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- python312Packages.dcmstack
- python312Packages.dcmstack.dist
- python312Packages.dipy
- python312Packages.dipy.dist
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.nipype
- python312Packages.nipype.dist
- python312Packages.pybids
- python312Packages.pybids.dist
- python312Packages.templateflow
- python312Packages.templateflow.dist

  16 packages built:

- python312Packages.dicom2nifti
- python312Packages.dicom2nifti.dist
- python312Packages.nibabel
- python312Packages.nibabel.dist
- python312Packages.nilearn
- python312Packages.nilearn.dist
- python312Packages.nipy
- python312Packages.nipy.dist
- python312Packages.nitime
- python312Packages.nitime.dist
- python312Packages.nitransforms
- python312Packages.nitransforms.dist
- python312Packages.pymedio
- python312Packages.pymedio.dist
- python312Packages.torchio
- python312Packages.torchio.dist

all failures exist on master
