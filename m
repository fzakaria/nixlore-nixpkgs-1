From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmuxPlugins.extrakto: unstable-2021-04-04 -> 0-unstable-2024-08-25
Date: Thu, 10 Oct 2024 10:41:47 +0000
Message-ID: <338786.rc1795180600@nixpkgs.nixlore.dev>
In-Reply-To: <338786.patch.921e8400dc7d@nixpkgs.nixlore.dev>
References: <338786@nixpkgs.nixlore.dev> <338786.patch.921e8400dc7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338786#discussion_r1795180600
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -216,22 +216,23 @@ in rec {
> [...]
>        owner = "laktak";
>        repo = "extrakto";
> -      rev = "de8ac3e8a9fa887382649784ed8cae81f5757f77";
> -      sha256 = "0mkp9r6mipdm7408w7ls1vfn6i3hj19nmir2bvfcp12b69zlzc47";
> +      rev = "bf9e666f2a6a8172ebe99fff61b574ba740cffc2";
> +      sha256 = "sha256-kIhJKgo1BDTeFyAPa//f/TrhPfV9Rfk9y4qMhIpCydk=";
>      };
>      nativeBuildInputs = [ pkgs.makeWrapper ];

Needed for `patchShebangs` to find the python interpreter.
```suggestion
    nativeBuildInputs = [ pkgs.makeWrapper ];
    buildInputs = [ pkgs.python3 ];
```
