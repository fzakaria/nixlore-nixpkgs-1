From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hdf5 missing from $NIX_LD_LIBRARY_PATH
Date: Wed, 05 Jun 2024 21:13:07 +0000
Message-ID: <317539.c2150971895@nixpkgs.nixlore.dev>
In-Reply-To: <317539@nixpkgs.nixlore.dev>
References: <317539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317539#issuecomment-2150971895
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think that is considered a bug, but expected behavior:
Putting `hfd5` in `environment.systemPackages` exposes the executables from `<store-path>/bin` of the package system wide, but not its libraries.

I have never tried to run pip or uv under nix, but it sounds like you rather want to use a nix shell for that purpose.
