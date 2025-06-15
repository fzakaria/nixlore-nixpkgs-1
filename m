From: "wulpine" <wulpine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goreman: use finalAttrs
Date: Sun, 15 Jun 2025 22:29:40 +0000
Message-ID: <416966.rc2148844629@nixpkgs.nixlore.dev>
In-Reply-To: <416966.patch.359e2b3f4f25@nixpkgs.nixlore.dev>
References: <416966@nixpkgs.nixlore.dev> <416966.patch.359e2b3f4f25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416966#discussion_r2148844629
X-GitHub-Login: wulpine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goreman/package.nix b/pkgs/by-name/go/goreman/package.nix
> @@ -3,17 +3,16 @@
> [...]
>    pname = "goreman";
>    version = "0.3.16";
>  
>    src = fetchFromGitHub {
>      owner = "mattn";
>      repo = "goreman";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
