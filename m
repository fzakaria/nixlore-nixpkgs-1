From: "eeedean" <eeedean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lmstudio: 0.2.22 -> 0.2.23
Date: Thu, 23 May 2024 08:20:16 +0000
Message-ID: <310914.rc1611230710@nixpkgs.nixlore.dev>
In-Reply-To: <310914.patch.da46df28dc98@nixpkgs.nixlore.dev>
References: <310914@nixpkgs.nixlore.dev> <310914.patch.da46df28dc98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310914#discussion_r1611230710
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmstudio/package.nix b/pkgs/by-name/lm/lmstudio/package.nix
> @@ -5,13 +5,13 @@
> [...]
> +  version = "0.2.23";
>    meta = {
>      description = "LM Studio is an easy to use desktop app for experimenting with local and open-source Large Language Models (LLMs)";
>      homepage = "https://lmstudio.ai/";
>      license = lib.licenses.unfree;
>      mainProgram = "lmstudio";
> -    maintainers = with lib.maintainers; [ drupol eeedean ];
> +    maintainers = with lib.maintainers; [ eeedean ];

If you feel like it, you could also add yourself as a maintainer.
