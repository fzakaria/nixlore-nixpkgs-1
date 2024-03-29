From: "stehessel" <stehessel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vals: fix repo origin
Date: Fri, 29 Mar 2024 17:15:06 +0000
Message-ID: <297746.rc1544707897@nixpkgs.nixlore.dev>
In-Reply-To: <297746.patch.cc6cff713acf@nixpkgs.nixlore.dev>
References: <297746@nixpkgs.nixlore.dev> <297746.patch.cc6cff713acf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297746#discussion_r1544707897
X-GitHub-Login: stehessel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vals/default.nix b/pkgs/tools/security/vals/default.nix
> @@ -6,13 +6,14 @@ buildGoModule rec {
> [...]
> +    owner = "helmfile";
>      repo = pname;
>      sha256 = "sha256-jD7fYvPOR6fwpCqNhxNXzjc8qtmjXkJy+f/L7t9Jlu4=";
>    };
>  
>    vendorHash = "sha256-b4GmDzRvWQzoKzQo7am/3M9cFqO+QNW4UxlWZrPswiA=";
>  
> +

```suggestion
```
