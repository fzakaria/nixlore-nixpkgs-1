From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixd: 2.2.3 -> 2.3.0
Date: Sat, 27 Jul 2024 20:57:09 +0000
Message-ID: <330206.rc1694016917@nixpkgs.nixlore.dev>
In-Reply-To: <330206.patch.06276436e036@nixpkgs.nixlore.dev>
References: <330206@nixpkgs.nixlore.dev> <330206.patch.06276436e036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330206#discussion_r1694016917
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
> @@ -16,22 +16,24 @@
> [...]
> -      hash = "sha256-1i4U012vqw84NuD5cjgfVX/he4vW9MyEeIetJ55g280=";
> +      hash = "sha256-iB6Hc3kgtsZ360JlAhPqCRWFTf3tawHEKYAeYt7DM4E=";
>      };
>  
>      nativeBuildInputs = [
>        meson
>        ninja
> +      python312

Wouldn't it be better to use `python3` instead?
