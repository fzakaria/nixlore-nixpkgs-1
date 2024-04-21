From: "tmuehlbacher" <tmuehlbacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polkit: 123 -> 124
Date: Sun, 21 Apr 2024 10:27:29 +0000
Message-ID: <295087.rc1573703165@nixpkgs.nixlore.dev>
In-Reply-To: <295087.rc1573375926@nixpkgs.nixlore.dev>
References: <295087@nixpkgs.nixlore.dev> <295087.rc1573375926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295087#discussion_r1573703165
X-GitHub-Login: tmuehlbacher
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

Thanks for reviewing, applied the change.

Also split the update commit into two parts for maybe better provenance for the switch from gitlab to github.
