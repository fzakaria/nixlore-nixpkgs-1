From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zsh-nix-shell default.nix
Date: Wed, 23 Oct 2024 08:41:16 +0000
Message-ID: <347938.rc1812211615@nixpkgs.nixlore.dev>
In-Reply-To: <347938.patch.1c44e546e25b@nixpkgs.nixlore.dev>
References: <347938@nixpkgs.nixlore.dev> <347938.patch.1c44e546e25b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347938#discussion_r1812211615
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zsh-nix-shell/default.nix b/pkgs/shells/zsh/zsh-nix-shell/default.nix
> @@ -16,14 +16,15 @@ stdenv.mkDerivation rec {
> [...]
> +    install -D nix-shell.plugin.zsh --target-directory="$out/share/zsh-nix-shell"
> +    install -D scripts/* --target-directory="$out/share/zsh-nix-shell/scripts"
>    '';
>  
>    meta = with lib; {
> -    description = "zsh plugin that lets you use zsh in nix-shell shell";
> -    homepage = src.meta.homepage;
> +    description = "zsh plugin that lets you use Zsh in nix-shell shell";

```suggestion
    description = "Plugin that lets you use zsh in nix-shell shell";
```
