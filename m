From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.1.30 -> 0.1.31
Date: Sun, 14 Apr 2024 00:06:24 +0000
Message-ID: <303708.rc1564333923@nixpkgs.nixlore.dev>
In-Reply-To: <303708.rc1563852698@nixpkgs.nixlore.dev>
References: <303708@nixpkgs.nixlore.dev> <303708.rc1563852698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303708#discussion_r1564333923
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ollama/default.nix b/pkgs/tools/misc/ollama/default.nix
> @@ -19,23 +19,24 @@
> [...]
> -, acceleration ? null
> -
>  , testers
>  , ollama
> +
> +, config
> +  # one of `[ null "rocm" "cuda" ]`
> +, acceleration ? null

I would like to keep the nixos option named the same as the package parameter if at all possible. Are there any rules on package naming across all of nixpkgs? Such as no underscores, only dashes, or anything along those lines? So I can figure out a nice name that would be fitting and that won't cause conflicts in the future.
