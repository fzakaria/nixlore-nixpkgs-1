From: "semi710" <semi710@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf-preview: init at 0-unstable-2025-06-26
Date: Sat, 28 Jun 2025 14:53:29 +0000
Message-ID: <420244.rc2173313506@nixpkgs.nixlore.dev>
In-Reply-To: <420244.rc2173296965@nixpkgs.nixlore.dev>
References: <420244@nixpkgs.nixlore.dev> <420244.rc2173296965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420244#discussion_r2173313506
X-GitHub-Login: semi710
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fz/fzf-preview/package.nix b/pkgs/by-name/fz/fzf-preview/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +  # Security
> +  openssl,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "fzf-preview";
> +  version = "unstable-2025-06-26";

I am doing the change, but why do we need `0-` before the string?
