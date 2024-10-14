From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox: Can't find help file
Date: Mon, 14 Oct 2024 03:58:50 +0000
Message-ID: <347870.c2409896347@nixpkgs.nixlore.dev>
In-Reply-To: <347870@nixpkgs.nixlore.dev>
References: <347870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347870#issuecomment-2409896347
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As virtualbox can not find a specific file (cf. the error message), you should check if the docs are already build/available. If not, ensure that they are build. If they are already build/available, you would likely have to copy / symlink the files (https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/virtualbox/default.nix) so that they are reachable / usable once the build finished.
