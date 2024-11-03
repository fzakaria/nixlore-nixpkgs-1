From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsis: 3.06.1 -> 3.11
Date: Sun, 03 Nov 2024 09:20:36 +0000
Message-ID: <349866.rc1826928205@nixpkgs.nixlore.dev>
In-Reply-To: <349866.r2411802243@nixpkgs.nixlore.dev>
References: <349866@nixpkgs.nixlore.dev> <349866.r2411802243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349866#discussion_r1826928205
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nsis/default.nix b/pkgs/development/tools/nsis/default.nix
> @@ -10,17 +10,17 @@
> [...]
> -  version = "3.06.1";
> +  version = "3.10";
>  
>    src =
>      fetchurl {
>        url = "mirror://sourceforge/project/nsis/NSIS%203/${version}/nsis-${version}-src.tar.bz2";
> -      sha256 = "1w1z2m982l6j8lw8hy91c3979wbnqglcf4148f9v79vl32znhpcv";
> +      sha256 = "11b54a6307ab46fef505b2700aaf6f62847c25aa6eebaf2ae0aab2f17f0cb297";

```suggestion
      hash = "";
```
