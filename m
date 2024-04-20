From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polkit: 123 -> 124
Date: Sat, 20 Apr 2024 19:12:34 +0000
Message-ID: <295087.rc1573375926@nixpkgs.nixlore.dev>
In-Reply-To: <295087.patch.4b8fa41e8346@nixpkgs.nixlore.dev>
References: <295087@nixpkgs.nixlore.dev> <295087.patch.4b8fa41e8346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295087#discussion_r1573375926
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/polkit/default.nix b/pkgs/development/libraries/polkit/default.nix
> @@ -38,26 +38,22 @@ let
> [...]
> -    hash = "sha256-/kjWkh6w2FYgtYWzw3g3GlWJKKpkJ3cqwfE0iDqJctw=";
> +    hash = "sha256-Vc9G2xK6U1cX+xW2BnKp3oS/ACbSXS/lztbFP5oJOlM=";
>    };
>  
>    patches = [
>      # Allow changing base for paths in pkg-config file as before.
>      # https://gitlab.freedesktop.org/polkit/polkit/-/merge_requests/100
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
