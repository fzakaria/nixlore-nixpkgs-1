From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] zotify: init at 0.6.13
Date: Thu, 16 May 2024 23:55:20 +0000
Message-ID: <310701.rc1604190506@nixpkgs.nixlore.dev>
In-Reply-To: <310701.patch.9982056b38f1@nixpkgs.nixlore.dev>
References: <310701@nixpkgs.nixlore.dev> <310701.patch.9982056b38f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310701#discussion_r1604190506
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotify/package.nix b/pkgs/by-name/zo/zotify/package.nix
> @@ -0,0 +1,46 @@
> +{
> +  fetchFromGitHub,
> +  python3Packages,
> +  lib,
> +}:
> +python3Packages.buildPythonApplication rec {
> +  pname = "zotify";
> +  version = "0.16.13";

```suggestion
  version = "0.6.13";
```
https://github.com/zotify-dev/zotify/blob/5da27d32a1f522e80a3129c61f939b1934a0824a/setup.cfg#L3
