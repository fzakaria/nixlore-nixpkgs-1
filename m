From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] zotify: init at 0.6.13
Date: Sun, 12 May 2024 06:27:09 +0000
Message-ID: <310701.rc1597561777@nixpkgs.nixlore.dev>
In-Reply-To: <310701.r2051298557@nixpkgs.nixlore.dev>
References: <310701@nixpkgs.nixlore.dev> <310701.r2051298557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310701#discussion_r1597561777
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zotify/default.nix b/pkgs/tools/misc/zotify/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  librespot,
> +  pwinput,
> +  lib,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "zotify";
> +  version = "0.16.13";

```suggestion
  version = "0.16.13";

```
