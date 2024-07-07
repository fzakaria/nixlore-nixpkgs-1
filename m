From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpac: 2.2.1 -> 2.4.0, clear knownVulnerabilities list
Date: Sun, 07 Jul 2024 14:42:23 +0000
Message-ID: <305402.rc1667708282@nixpkgs.nixlore.dev>
In-Reply-To: <305402.patch.85b246b6d48e@nixpkgs.nixlore.dev>
References: <305402@nixpkgs.nixlore.dev> <305402.patch.85b246b6d48e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305402#discussion_r1667708282
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gpac/default.nix b/pkgs/applications/video/gpac/default.nix
> @@ -1,39 +1,16 @@
>  { lib, stdenv, fetchFromGitHub, fetchpatch, pkg-config, zlib }:
>  
>  stdenv.mkDerivation rec {
> -  version = "2.2.1";
> +  version = "2.4.0";
>    pname = "gpac";

```suggestion
  pname = "gpac";
  version = "2.4.0";
```
