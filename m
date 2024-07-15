From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arma3-unix-launcher: init at 413
Date: Mon, 15 Jul 2024 20:17:35 +0000
Message-ID: <324452.rc1678342093@nixpkgs.nixlore.dev>
In-Reply-To: <324452.rc1678324795@nixpkgs.nixlore.dev>
References: <324452@nixpkgs.nixlore.dev> <324452.rc1678324795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324452#discussion_r1678342093
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arma3-unix-launcher/package.nix b/pkgs/by-name/ar/arma3-unix-launcher/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "arma3-unix-launcher";
> +  version = "383-unstable-2024-07-05";
> +  src = fetchFromGitHub {
> +    owner = "muttleyxd";
> +    repo = finalAttrs.pname;

What is considered the proper way to resolve suggestions? For the previous ones I committed the changes locally, squashed the commit into the original commit and then force pushed, I have a feeling that isn't the proper way, but I also assume using GitHub's "commit suggestion" button results in messy commits?
