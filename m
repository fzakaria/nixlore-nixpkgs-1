From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snipe-it: 8.0.4 -> 8.1.0
Date: Tue, 29 Apr 2025 15:30:31 +0000
Message-ID: <402848.rc2066831536@nixpkgs.nixlore.dev>
In-Reply-To: <402848.patch.f06611a4ef94@nixpkgs.nixlore.dev>
References: <402848@nixpkgs.nixlore.dev> <402848.patch.f06611a4ef94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402848#discussion_r2066831536
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snipe-it/package.nix b/pkgs/by-name/sn/snipe-it/package.nix
> @@ -9,16 +9,16 @@
>  
>  php84.buildComposerProject2 (finalAttrs: {
>    pname = "snipe-it";
> -  version = "8.0.4";
> +  version = "8.1.0";
>  
>    src = fetchFromGitHub {
>      owner = "snipe";

```suggestion
    owner = "grokability";
```

Project got moved to the grokability namespace.
