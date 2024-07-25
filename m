From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.tmux-floax: init at unstable-2024-07-24
Date: Thu, 25 Jul 2024 04:42:14 +0000
Message-ID: <329683.rc1690793814@nixpkgs.nixlore.dev>
In-Reply-To: <329683.patch.7c57f195d451@nixpkgs.nixlore.dev>
References: <329683@nixpkgs.nixlore.dev> <329683.patch.7c57f195d451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329683#discussion_r1690793814
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -707,6 +707,26 @@ in rec {
> [...]
> +    src = fetchFromGitHub {
> +      owner = "omerxx";
> +      repo = "tmux-floax";
> +      rev = "46c0a6a8c3cf79b83d1b338f547acbbd1d306301";
> +      hash = "sha256-bALZfVWcoAzcTeWwkBHhi7TzUQJicOBTNdeJh3O/Bj8=";
> +    };
> +    meta = with lib; {
> +      description = "The missing floating pane for Tmux";

```suggestion
      description = "Floating pane for Tmux";
```
