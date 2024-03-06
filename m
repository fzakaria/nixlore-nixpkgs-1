From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rizin: 0.6.3 -> 0.7.2, cutter: 2.3.4 -> 2.3.4
Date: Wed, 06 Mar 2024 10:57:57 +0000
Message-ID: <293264.rc1514263495@nixpkgs.nixlore.dev>
In-Reply-To: <293264.patch.6b2e55e2bbfb@nixpkgs.nixlore.dev>
References: <293264@nixpkgs.nixlore.dev> <293264.patch.6b2e55e2bbfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293264#discussion_r1514263495
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/rizin/default.nix b/pkgs/development/tools/analysis/rizin/default.nix
> @@ -26,11 +25,11 @@
>  
>  let rizin = stdenv.mkDerivation rec {
>    pname = "rizin";
> -  version = "0.6.3";
> +  version = "0.7.1";

```suggestion
  version = "0.7.2";
```
