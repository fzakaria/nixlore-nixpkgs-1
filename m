From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writableDirWrapper: init
Date: Mon, 02 Dec 2024 22:47:04 +0000
Message-ID: <361114.rc1866731459@nixpkgs.nixlore.dev>
In-Reply-To: <361114.r2474102193@nixpkgs.nixlore.dev>
References: <361114@nixpkgs.nixlore.dev> <361114.r2474102193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361114#discussion_r1866731459
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writable-dir-wrapper/default.nix b/pkgs/build-support/writable-dir-wrapper/default.nix
> @@ -0,0 +1,190 @@
> [...]
> +
> +      : Source directory of the link, usually from the Nix store.
> +
> +      `dst` (String, _optional_)
> +
> +      : Destination directory of the link.
> +
> +      : _Default:_ the output path.

Very subjective, but I think it could be nice to have this argument match the [`entries`](https://github.com/NixOS/nixpkgs/blob/1663ca3de8d173aa899baf0462b807a24719d3ee/pkgs/build-support/trivial-builders/default.nix#L528) argument of `linkFarm` for a bit of consistency
