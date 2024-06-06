From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polyglot: init at version 3.5.1
Date: Thu, 06 Jun 2024 20:55:44 +0000
Message-ID: <316541.rc1630231780@nixpkgs.nixlore.dev>
In-Reply-To: <316541.patch.73acdf801667@nixpkgs.nixlore.dev>
References: <316541@nixpkgs.nixlore.dev> <316541.patch.73acdf801667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316541#discussion_r1630231780
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polyglot/package.nix b/pkgs/by-name/po/polyglot/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  libGL,
> +  xdg-utils,
> +  zip,
> +  zlib
> +}:
> +maven.buildMavenPackage rec {
> +  pname = "polyglot";
> +  version = "3.5.1";

```suggestion
  version = "3.5.1";

```
