From: "alper-han" <alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brisk: init at 2.3.0
Date: Fri, 30 May 2025 02:58:35 +0000
Message-ID: <367627.rc2115059321@nixpkgs.nixlore.dev>
In-Reply-To: <367627.patch.ecc4b5cfe9b9@nixpkgs.nixlore.dev>
References: <367627@nixpkgs.nixlore.dev> <367627.patch.ecc4b5cfe9b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367627#discussion_r2115059321
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brisk/package.nix b/pkgs/by-name/br/brisk/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +let
> +  version = "2.0.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "AminBhst";
> +    repo = "brisk";
> +    tag = "v${version}";
> +    hash = "sha256-V5ttjdmIK+vZ1iyR8j7e3mB5QOoclxhqJ1jELPKIHxY=";

```suggestion
    hash = "sha256-yU+BuqFcdOdwXTNkUEPXNFhc5NakplUWOI72wFYOAHI=";
```
