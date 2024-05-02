From: "eeedean" <eeedean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] added aarch64-darwin version of lmstudio + updated lmstudio to 0.2.22
Date: Thu, 02 May 2024 21:25:13 +0000
Message-ID: <308621.rc1588421294@nixpkgs.nixlore.dev>
In-Reply-To: <308621.rc1588416317@nixpkgs.nixlore.dev>
References: <308621@nixpkgs.nixlore.dev> <308621.rc1588416317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308621#discussion_r1588421294
X-GitHub-Login: eeedean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lmstudio/package.nix b/pkgs/by-name/lm/lmstudio/package.nix
> @@ -1,38 +1,25 @@
> [...]
>    meta = {
>      description = "LM Studio is an easy to use desktop app for experimenting with local and open-source Large Language Models (LLMs)";
>      homepage = "https://lmstudio.ai/";
>      license = lib.licenses.unfree;
>      mainProgram = "lmstudio";
>      maintainers = with lib.maintainers; [ drupol ];
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.linux ++ [ "aarch64-darwin" ];

Actually won't. [Apple Silicon (M1/M2/M3) is minimum requirement](https://lmstudio.ai/#what-are-the-minimum-hardware-/-software-requirements?) and there is no x86-Apple Silicon
