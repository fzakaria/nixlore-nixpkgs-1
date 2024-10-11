From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-lib: add exception to build olm on hydra
Date: Fri, 11 Oct 2024 13:07:49 +0000
Message-ID: <347899.c2407380347@nixpkgs.nixlore.dev>
In-Reply-To: <347899@nixpkgs.nixlore.dev>
References: <347899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347899#issuecomment-2407380347
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we go just with `permittedInsecurePackages` in `pkgs/top-level/release.nix` instead?

b0b4d2d06d44c971dd744d19d1b4edf1baab3658
