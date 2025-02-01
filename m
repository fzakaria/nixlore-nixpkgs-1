From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple-zsh-nix-shell: init at 0-unstable-2024-12-13
Date: Sat, 01 Feb 2025 20:29:58 +0000
Message-ID: <376935.rc1938340591@nixpkgs.nixlore.dev>
In-Reply-To: <376935.patch.b0f49863a4d7@nixpkgs.nixlore.dev>
References: <376935@nixpkgs.nixlore.dev> <376935.patch.b0f49863a4d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376935#discussion_r1938340591
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simple-zsh-nix-shell/package.nix b/pkgs/by-name/si/simple-zsh-nix-shell/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    install -D *.{sh,zsh} -t $out/share/simple-zsh-nix-shell
> +  '';
> +
> +  meta = {
> +    description = "zsh plugin that lets you use zsh in nix shells";

The description should not start with a lowercase letter.
See https://nixos.org/manual/nixpkgs/stable/#var-meta-description
