From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fgqcanvas: Init at 0.1
Date: Sun, 21 Apr 2024 16:47:39 +0000
Message-ID: <303714.rc1573852481@nixpkgs.nixlore.dev>
In-Reply-To: <303714.patch.c34da8426192@nixpkgs.nixlore.dev>
References: <303714@nixpkgs.nixlore.dev> <303714.patch.c34da8426192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303714#discussion_r1573852481
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fg/fgqcanvas/package.nix b/pkgs/by-name/fg/fgqcanvas/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +, lib
> +# Package dependencies
> +, qt5
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "fgqcanvas";
> +  version = "unstable-11-02-2024";

```suggestion
  version = "unstable-2024-02-11";
```
YYYY-MM-DD is the internet standard -> RFC3339, ISO8601
