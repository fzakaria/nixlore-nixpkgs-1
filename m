From: "zvolin" <zvolin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17.{clang,tblgen}: fix builds on aarch64
Date: Tue, 11 Feb 2025 13:49:55 +0000
Message-ID: <381163.c2650884202@nixpkgs.nixlore.dev>
In-Reply-To: <381163@nixpkgs.nixlore.dev>
References: <381163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381163#issuecomment-2650884202
X-GitHub-Login: zvolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` but it wanted to build so many packages that I was afraid of my (limited) disk space
