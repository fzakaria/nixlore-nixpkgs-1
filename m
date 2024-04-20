From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.nord: update repo and metadata
Date: Sat, 20 Apr 2024 18:47:30 +0000
Message-ID: <290575.rc1573369611@nixpkgs.nixlore.dev>
In-Reply-To: <290575.patch.c9fa7b4dc758@nixpkgs.nixlore.dev>
References: <290575@nixpkgs.nixlore.dev> <290575.patch.c9fa7b4dc758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290575#discussion_r1573369611
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -397,10 +397,23 @@ in rec {
> [...]
>      src = pkgs.fetchFromGitHub {
> -      owner = "arcticicestudio";
> -      repo = "nord-tmux";
> +      owner = "nordtheme";
> +      repo = "tmux";
>        rev = "v${version}";
> -      sha256 = "14xhh49izvjw4ycwq5gx4if7a0bcnvgsf3irywc3qps6jjcf5ymk";
> +      sha256 = "sha256-s/rimJRGXzwY9zkOp9+2bAF1XCT9FcyZJ1zuHxOBsJM=";

```suggestion
      hash = "sha256-s/rimJRGXzwY9zkOp9+2bAF1XCT9FcyZJ1zuHxOBsJM=";
```
