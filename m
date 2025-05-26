From: "ProjectInitiative" <ProjectInitiative@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `linuxKernel.packages.linux_6_14.evdi`
Date: Mon, 26 May 2025 17:15:10 +0000
Message-ID: <405908.c2910301109@nixpkgs.nixlore.dev>
In-Reply-To: <405908@nixpkgs.nixlore.dev>
References: <405908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405908#issuecomment-2910301109
X-GitHub-Login: ProjectInitiative
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could not reproduce against `unstable` running `nix build .#pkgs.linuxPackages_latest.evdi --rebuild`. I believe the issue was attempting to use a nixpkgs stable kernel and unstable module without knowing it.
