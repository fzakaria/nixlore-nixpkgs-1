From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libzim: Add upstream icu76 compat patch, kiwix: 2.3.1-unstable-2024-02-20 -> 2.4.1, libkiwix: 13.1.0 -> 14.0.0
Date: Sun, 02 Mar 2025 15:35:33 +0000
Message-ID: <385849.rc1976655475@nixpkgs.nixlore.dev>
In-Reply-To: <385849.patch.2265e3014c02@nixpkgs.nixlore.dev>
References: <385849@nixpkgs.nixlore.dev> <385849.patch.2265e3014c02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385849#discussion_r1976655475
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libzim/package.nix b/pkgs/by-name/li/libzim/package.nix
> @@ -23,6 +24,14 @@ stdenv.mkDerivation rec {
>      hash = "sha256-z22+cDlFQtLMLFh5+7Nt9LsGFyBPi3HeZhYb0LK86Oc=";
>    };
>  
> +  patches = [
> +    # Upstream patch for ICU76 compatibility.
> +    (fetchpatch {

```suggestion
		# https://github.com/openzim/libzim/pull/936
    (fetchpatch {
```
