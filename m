From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-backup-extractor: 20210909062443-4c55371 -> 0-unstable-2025-01-15-62310d4
Date: Fri, 14 Feb 2025 21:16:31 +0000
Message-ID: <379853.rc1956724852@nixpkgs.nixlore.dev>
In-Reply-To: <379853.patch.96fec868052a@nixpkgs.nixlore.dev>
References: <379853@nixpkgs.nixlore.dev> <379853.patch.96fec868052a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379853#discussion_r1956724852
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/android-backup-extractor/package.nix b/pkgs/by-name/an/android-backup-extractor/package.nix
> @@ -6,13 +6,13 @@
>    jre,
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation {
>    pname = "android-backup-extractor";
> -  version = "20210909062443-4c55371";
> +  version = "unstable-2025-01-15-62310d4";

```suggestion
  version = "0-unstable-2025-01-15-62310d4";
```
