From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: form `GOFLAGS` from `goFlags`
Date: Sun, 01 Dec 2024 18:18:15 +0000
Message-ID: <359744.rc1864973948@nixpkgs.nixlore.dev>
In-Reply-To: <359744.patch.fd5eeb97c350@nixpkgs.nixlore.dev>
References: <359744@nixpkgs.nixlore.dev> <359744.patch.fd5eeb97c350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359744#discussion_r1864973948
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -385,6 +385,25 @@ appendToVar() {
>      fi
>  }
>  
> +removeAllPrefixedFromVar() {

Yes, this is something that would be useful globally, but should probably stay in `module.nix` until the testing is done.
