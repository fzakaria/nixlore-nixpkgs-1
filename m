From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] await: 1.0.2 -> 1.0.5
Date: Sat, 19 Oct 2024 13:24:54 +0000
Message-ID: <349294.rc1807326671@nixpkgs.nixlore.dev>
In-Reply-To: <349294.patch.bff72c175e95@nixpkgs.nixlore.dev>
References: <349294@nixpkgs.nixlore.dev> <349294.patch.bff72c175e95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349294#discussion_r1807326671
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/await/package.nix b/pkgs/by-name/aw/await/package.nix
> @@ -3,20 +3,24 @@
> [...]
> -    hash = "sha256-qvSRuRLZnUptXYknyRn4GgmYtj9BnI8flN6EhadbKMw=";
> +    hash = "sha256-0U9eLQDvHnRUJt46AI4bDWZfGynqjaWs9teidWP3RsA=";
>    };
>  
> -  nativeBuildInputs = [ installShellFiles ];
> +  nativeBuildInputs = [
> +    installShellFiles
> +    versionCheckHook

`versionCheckHook` should be in `nativeInstallCheckInputs`, please see `doc/hooks/versionCheckHook.section.md`
