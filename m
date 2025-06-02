From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Mon, 02 Jun 2025 15:12:48 +0000
Message-ID: <413255.rc2121463259@nixpkgs.nixlore.dev>
In-Reply-To: <413255.patch.c81e4553eb28@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev> <413255.patch.c81e4553eb28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#discussion_r2121463259
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -11,19 +11,98 @@
> [...]
>    pname = "fex";
> -  version = "2505";
> +  # version = "2505";
> +  version = "5811914a784cc6fdfdc90242ab7f8ea6ff39ec38";
>  
>    src = fetchFromGitHub {
> -    owner = "FEX-Emu";
> +    owner = "neobrain";

This is currently required for https://github.com/neobrain/FEX/commit/5811914a784cc6fdfdc90242ab7f8ea6ff39ec38 , which will be included in the next FEX release (2506).
