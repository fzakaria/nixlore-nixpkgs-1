From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fetchFromGitHub add LFS support & Spacenav updates
Date: Thu, 12 Sep 2024 08:27:19 +0000
Message-ID: <263120.rc1756387287@nixpkgs.nixlore.dev>
In-Reply-To: <263120.patch.d6f44b234919@nixpkgs.nixlore.dev>
References: <263120@nixpkgs.nixlore.dev> <263120.patch.d6f44b234919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263120#discussion_r1756387287
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libspnav/default.nix b/pkgs/development/libraries/libspnav/default.nix
> @@ -1,25 +1,19 @@
>  { stdenv, lib, fetchFromGitHub, libX11, fixDarwinDylibNames }:
>  
>  stdenv.mkDerivation rec {
> -  version = "0.2.3";
> +  version = "1.1";
>    pname = "libspnav";

```suggestion
  pname = "libspnav";
  version = "1.1";
```
