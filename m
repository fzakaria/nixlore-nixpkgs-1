From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isync: 1.5.0-unstable-2024-09-29 -> 1.5.1
Date: Sat, 19 Apr 2025 07:20:27 +0000
Message-ID: <399791.rc2051418643@nixpkgs.nixlore.dev>
In-Reply-To: <399791.patch.4cbe8cbd500e@nixpkgs.nixlore.dev>
References: <399791@nixpkgs.nixlore.dev> <399791.patch.4cbe8cbd500e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399791#discussion_r2051418643
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/isync/default.nix b/pkgs/tools/networking/isync/default.nix
> @@ -20,21 +20,20 @@
> [...]
> -  version = "1.5.0-unstable-2024-09-29";
> +  version = "1.5.1";
>  
>    src = fetchgit {
>      url = "https://git.code.sf.net/p/isync/isync";
> -    rev = "3c4b5f1c83a568f18c14c93aab95c9a853edfd15";
> -    hash = "sha256-MRjWr88sxd3C+YTMCqEymxmLj5h+uJKh9mcG+aEqf64=";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
