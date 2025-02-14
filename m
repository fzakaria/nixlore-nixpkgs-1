From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dicom2nifti: fix build and add osbm as maintainer
Date: Fri, 14 Feb 2025 16:01:35 +0000
Message-ID: <381453.c2659710000@nixpkgs.nixlore.dev>
In-Reply-To: <381453@nixpkgs.nixlore.dev>
References: <381453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381453#issuecomment-2659710000
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After installing `pydicom-data` as a package from Pypi and reaching the same conclusion, I'm more inclined to believe that the pydicom decoder is simply broken on darwin architectures.
@SuperSandro2000 Aside from reproducing the error and opening issues on the upstream repository, what is the procedure for this as far as the PR is concerned?

EDIT: For future note: [`meta.badPlatforms`](https://github.com/GaetanLePage/nixpkgs/blob/a795c06ab7e9c66d5ec7c7377ce6649968604b2b/pkgs/development/python-modules/pydicom/default.nix#L99) is indeed the correct way to go
