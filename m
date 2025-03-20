From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] homepage-dashboard: 0.10.9 -> 1.0.4
Date: Thu, 20 Mar 2025 05:58:24 +0000
Message-ID: <391235.rc2004870766@nixpkgs.nixlore.dev>
In-Reply-To: <391235.patch.60ec94a629d2@nixpkgs.nixlore.dev>
References: <391235@nixpkgs.nixlore.dev> <391235.patch.60ec94a629d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391235#discussion_r2004870766
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homepage-dashboard/package.nix b/pkgs/by-name/ho/homepage-dashboard/package.nix
> @@ -26,63 +27,68 @@ let
> [...]
> +  version = "1.0.4";
>  
>    src = fetchFromGitHub {
>      owner = "gethomepage";
>      repo = "homepage";
> -    rev = "v${version}";
> -    hash = "sha256-q8+uoikHMQVuTrVSH8tPsoI5655ZStMc/7tmoAfoZIY=";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
