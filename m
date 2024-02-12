From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ext3grep: init at 0.10.2
Date: Mon, 12 Feb 2024 20:38:33 +0000
Message-ID: <288134.rc1486745624@nixpkgs.nixlore.dev>
In-Reply-To: <288134.patch.597c5d2f710b@nixpkgs.nixlore.dev>
References: <288134@nixpkgs.nixlore.dev> <288134.patch.597c5d2f710b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288134#discussion_r1486745624
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/ext3grep/package.nix b/pkgs/by-name/ex/ext3grep/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    hash = "sha256-WG8+k50v/XgvbwBrgaPfLcR3xtoD8h7biGDFxPcZjz4=";
> +  };
> +
> +  nativeBuildInputs = [ e2fsprogs ];
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://salsa.debian.org/pkg-security-team/ext3grep/-/raw/debian/master/debian/patches/001_fix-ftbfs-e2fsprogs_1.42-WIP-702.diff";

```suggestion
      url = "https://salsa.debian.org/pkg-security-team/ext3grep/-/raw/6150141b945dd12240629c07ada0a033b275baeb/debian/patches/001_fix-ftbfs-e2fsprogs_1.42-WIP-702.diff";
```
