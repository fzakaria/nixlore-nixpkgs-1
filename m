From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bmfdec: init at unstable
Date: Mon, 07 Jul 2025 03:55:44 +0000
Message-ID: <423079.rc2188913684@nixpkgs.nixlore.dev>
In-Reply-To: <423079.patch.fc9b8fb8db92@nixpkgs.nixlore.dev>
References: <423079@nixpkgs.nixlore.dev> <423079.patch.fc9b8fb8db92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423079#discussion_r2188913684
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bm/bmfdec/package.nix b/pkgs/by-name/bm/bmfdec/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "bmfdec";
> +  version = "unstable-2023-04-16";

```suggestion
  version = "0-unstable-2023-04-16";
```
If there's no tags nor other kinds of versioning, the `version` attr must start with a zero
