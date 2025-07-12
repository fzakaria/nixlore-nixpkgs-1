From: "purew" <purew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prime-server: Expand `platforms` to include `darwin`
Date: Sat, 12 Jul 2025 01:08:20 +0000
Message-ID: <424475.rc2202212023@nixpkgs.nixlore.dev>
In-Reply-To: <424475@nixpkgs.nixlore.dev>
References: <424475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424475#discussion_r2202212023
X-GitHub-Login: purew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10657,12 +10657,12 @@ self: super: with self; {
> [...]
> +  openai-agents = callPackage ../development/python-modules/openai-agents { };
> +
>    openai-whisper = callPackage ../development/python-modules/openai-whisper { };
>  
>    openaiauth = callPackage ../development/python-modules/openaiauth { };
>  
> -  openai-agents = callPackage ../development/python-modules/openai-agents { };
> -

This unrelated diff was triggered by `nix-shell --run treefmt` at the root of the repo as instructed in the earlier failing CI check:

https://github.com/user-attachments/assets/9289b9dc-0149-4578-8652-be1df7b50821
