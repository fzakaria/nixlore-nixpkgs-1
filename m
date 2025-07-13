From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ia-writer-mono: init at 0-unstable-2023-06-16
Date: Sun, 13 Jul 2025 15:59:08 +0000
Message-ID: <424810.rc2203435347@nixpkgs.nixlore.dev>
In-Reply-To: <424810.patch.e1d28ae48680@nixpkgs.nixlore.dev>
References: <424810@nixpkgs.nixlore.dev> <424810.patch.e1d28ae48680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424810#discussion_r2203435347
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ia/ia-writer-mono/package.nix b/pkgs/by-name/ia/ia-writer-mono/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "ia-writer-mono";
> +  version = "unstable-2023-06-16";

```suggestion
  version = "0-unstable-2023-06-16";
```
Version strings must start with a digit. If the source provides no tags or versioning whatsoever, the format is `0-unstable-DATE`
