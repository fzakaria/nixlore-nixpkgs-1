From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxedo-rs: 0.2.3 -> 0.3.0
Date: Mon, 29 Jan 2024 18:10:48 +0000
Message-ID: <268559.rc1470004268@nixpkgs.nixlore.dev>
In-Reply-To: <268559.rc1469896727@nixpkgs.nixlore.dev>
References: <268559@nixpkgs.nixlore.dev> <268559.rc1469896727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268559#discussion_r1470004268
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-rs/default.nix b/pkgs/os-specific/linux/tuxedo-rs/default.nix
> @@ -1,29 +1,43 @@
> [...]
>    # NOTE: This src is shared with tailor-gui.
>    # When updating, the tailor-gui.cargoDeps hash needs to be updated.
>    src = fetchFromGitHub {
> -    owner = "AaronErhardt";
> -    repo = "tuxedo-rs";
> -    rev = "74b863e6dcb1ec2e6c8fb02c16bb6f23b59e67f6";
> -    hash = "sha256-Yujki2vGzaT8Ze5Usk8FPg8bn86MvyyPTiWuWwEw7Xs=";
> +    inherit owner;

I see, thanks. Good to know. I suppose this isn't an issue for the version? In such a case, you would probably want the source to change with the version, right?
