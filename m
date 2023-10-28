From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peazip: use system compression programs
Date: Sat, 28 Oct 2023 02:36:04 +0000
Message-ID: <263848.rc1375151102@nixpkgs.nixlore.dev>
In-Reply-To: <263848.patch.7bdbfcf9df25@nixpkgs.nixlore.dev>
References: <263848@nixpkgs.nixlore.dev> <263848.patch.7bdbfcf9df25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263848#discussion_r1375151102
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/peazip/default.nix b/pkgs/tools/archivers/peazip/default.nix
> @@ -47,36 +53,47 @@ stdenv.mkDerivation rec {
> [...]
> +    echo ${lib.makeBinPath [
> +      _7z
> +      archiver
> +      brotli
> +      upx
> +      zpaq
> +      zstd
> +    ]}

```suggestion
```
