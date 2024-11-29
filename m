From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGoModule: Use the `env` attribute to pass environment variables
Date: Fri, 29 Nov 2024 21:05:48 +0000
Message-ID: <359641.c2508664379@nixpkgs.nixlore.dev>
In-Reply-To: <359641@nixpkgs.nixlore.dev>
References: <359641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359641#issuecomment-2508664379
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a plan to also move `GOFLAGS` in the future?
Currently, the nix logic adds additional values to `GOFLAGS`, but that could also be done from bash as well.
I did it like this: https://github.com/NixOS/nixpkgs/blob/9273a741451445a07834a4f2010f1040de0aaeef/pkgs/build-support/go/build-hook.sh#L6-L20

(This doesn't handle the current nix-side `GOFLAGS` validation `warnIf`s)

---
(I don't have a lot of experience with different variable types in bash, so I might have some misconceptions.)
