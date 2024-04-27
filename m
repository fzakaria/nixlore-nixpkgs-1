From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obj-magic: init at unstable-2020-09-20
Date: Sat, 27 Apr 2024 16:38:05 +0000
Message-ID: <306627.rc1581856318@nixpkgs.nixlore.dev>
In-Reply-To: <306627.patch.8811a8fafc24@nixpkgs.nixlore.dev>
References: <306627@nixpkgs.nixlore.dev> <306627.patch.8811a8fafc24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306627#discussion_r1581856318
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obj-magic/package.nix b/pkgs/by-name/ob/obj-magic/package.nix
> @@ -0,0 +1,38 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "obj-magic";
> +  version = "unstable-2020-09-20";

```suggestion
  version = "0.5-unstable-2020-09-20";
```
I found a version in the [source code](https://github.com/tapio/obj-magic/blob/f25c9b78cee6529a3295ed314d1c200677dc56c0/src/obj-magic.cpp#L19).

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
