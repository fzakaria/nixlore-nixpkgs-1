From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lego: 4.17.4 -> 4.19.2
Date: Wed, 09 Oct 2024 18:37:27 +0000
Message-ID: <347554.rc1793985369@nixpkgs.nixlore.dev>
In-Reply-To: <347554.patch.7f51c5eaaf4b@nixpkgs.nixlore.dev>
References: <347554@nixpkgs.nixlore.dev> <347554.patch.7f51c5eaaf4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347554#discussion_r1793985369
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lego/default.nix b/pkgs/tools/admin/lego/default.nix
> @@ -2,16 +2,16 @@
> [...]
> +  version = "4.19.2";
>  
>    src = fetchFromGitHub {
>      owner = "go-acme";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-DF9Bx6CzZLdnyqe8PNWU2I9ym2SBDAjdwG9/zxvSjgs=";
> +    sha256 = "sha256-O4lzOZUiicmahxcbzPsEU2+tPDTCUun2JLeWZjpTZIQ=";

```suggestion
    hash = "sha256-O4lzOZUiicmahxcbzPsEU2+tPDTCUun2JLeWZjpTZIQ=";
```
