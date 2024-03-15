From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2024-03-13
Date: Fri, 15 Mar 2024 08:53:53 +0000
Message-ID: <295458.c1999198182@nixpkgs.nixlore.dev>
In-Reply-To: <295458@nixpkgs.nixlore.dev>
References: <295458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295458#issuecomment-1999198182
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `python3Packages.debugpy` regressed tests on *-darwin (both python versions, but it's OK on *-linux)
  https://hydra.nixos.org/build/253166753
  https://hydra.nixos.org/build/253209428
  Maintainer: @kira-bruneau
  Possibly due to the patch-level update in 120667371dfe6 from @mweinelt.
  Review says that more than 400 builds are blocked because of this one.
  https://github.com/NixOS/nixpkgs/pull/296478
