From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueutil: use the new apple-sdk
Date: Thu, 31 Oct 2024 19:04:01 +0000
Message-ID: <352660.rc1825040109@nixpkgs.nixlore.dev>
In-Reply-To: <352660.patch.339404456dd6@nixpkgs.nixlore.dev>
References: <352660@nixpkgs.nixlore.dev> <352660.patch.339404456dd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352660#discussion_r1825040109
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blueutil/package.nix b/pkgs/by-name/bl/blueutil/package.nix
> @@ -2,14 +2,11 @@
>    lib,
>    stdenv,
>    fetchFromGitHub,
> -  darwin,
> +  apple-sdk,

```suggestion
```
