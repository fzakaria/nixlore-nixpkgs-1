From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmap: init at 0.36-unstable-2024-08-20
Date: Thu, 08 Aug 2024 21:46:10 +0000
Message-ID: <320346.rc1710336003@nixpkgs.nixlore.dev>
In-Reply-To: <320346.patch.a10481869e41@nixpkgs.nixlore.dev>
References: <320346@nixpkgs.nixlore.dev> <320346.patch.a10481869e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320346#discussion_r1710336003
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnsmap/package.nix b/pkgs/by-name/dn/dnsmap/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  autoconf,
> +  automake,
> +}:

```suggestion
{
  autoconf,
  automake,
  fetchFromGitHub,
  lib,
  stdenv,
}:
```
There isn't consensus on this, so this is an optional comment.
I favor alphabetical order because it is very objective.
