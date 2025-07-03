From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: 1.0.38 -> 1.0.41
Date: Thu, 03 Jul 2025 18:15:28 +0000
Message-ID: <422048.rc2183465575@nixpkgs.nixlore.dev>
In-Reply-To: <422048.rc2183353088@nixpkgs.nixlore.dev>
References: <422048@nixpkgs.nixlore.dev> <422048.rc2183353088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422048#discussion_r2183465575
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -7,13 +7,13 @@
> [...]
>  
>    src = fetchzip {
>      url = "https://registry.npmjs.org/@anthropic-ai/claude-code/-/claude-code-${version}.tgz";
> -    hash = "sha256-flG9VlnQfMfGFBbs6RdQKSbceD/Tke19Euo8znR5OG0=";
> +    hash = "sha256-x8Bxh0iKqf8AsMQ+7zutSh53DbCRzM9s6s6BQkdbyXc=";
>    };
>  
>    npmDepsHash = "sha256-IOk/dPi43WqFb1mWC/48JMK5a8PeSHE2uKz+4qA3AYA=";

Oops, you're right, I ran the `update.sh` after I realized it's meant to be run from the nixpkgs top-dir and that seems to have messed it up again.

Thanks for the hint!
