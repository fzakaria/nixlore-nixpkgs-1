From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigerjython: init at 2.39
Date: Mon, 24 Jun 2024 10:51:23 +0000
Message-ID: <316431.rc1650813223@nixpkgs.nixlore.dev>
In-Reply-To: <316431.patch.79fea538ea51@nixpkgs.nixlore.dev>
References: <316431@nixpkgs.nixlore.dev> <316431.patch.79fea538ea51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316431#discussion_r1650813223
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tigerjython/package.nix b/pkgs/by-name/ti/tigerjython/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "tigerjython";
> +  version = "2.39";
> +
> +  src = fetchurl {
> +    url = "http://web.archive.org/web/20240119124245/https://tigerjython.ch/user/pages/download/TigerJython.tar.gz";
> +    sha256 = "sha256-PdoAOjr19aLmXYrLtMCq/tZ2Fqq7pINTuhFyMMiC0yM=";

```suggestion
    hash = "sha256-PdoAOjr19aLmXYrLtMCq/tZ2Fqq7pINTuhFyMMiC0yM=";
```
I recommend using `hash` instead of `sha256`
