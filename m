From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.dracula: 2.3.0 -> 3.0.0
Date: Mon, 06 Jan 2025 02:13:50 +0000
Message-ID: <370703.rc1903471494@nixpkgs.nixlore.dev>
In-Reply-To: <370703.patch.17035a6ec562@nixpkgs.nixlore.dev>
References: <370703@nixpkgs.nixlore.dev> <370703.patch.17035a6ec562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370703#discussion_r1903471494
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -197,12 +197,12 @@ in rec {
> [...]
> -    version = "2.3.0";
> +    version = "3.0.0";
>      src = fetchFromGitHub {
>        owner = "dracula";
>        repo = "tmux";
>        rev = "v${version}";
> -      sha256 = "IrNDBRopg9lgN5AfeXbhhh+uXiWQD2bjS1sNOgOJsu4=";
> +      sha256 = "VY4PyaQRwTc6LWhPJg4inrQf5K8+bp0+eqRhR7+Iexk=";

The sri hash should not be crippled and keep it's prefix and we should use the hash argument
