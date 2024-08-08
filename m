From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goxlr-utility: 1.1.1 -> 1.1.1-unstable-2024-08-06
Date: Thu, 08 Aug 2024 11:17:24 +0000
Message-ID: <332757.rc1709257776@nixpkgs.nixlore.dev>
In-Reply-To: <332757.rc1709002999@nixpkgs.nixlore.dev>
References: <332757@nixpkgs.nixlore.dev> <332757.rc1709002999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332757#discussion_r1709257776
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/goxlr-utility/default.nix b/pkgs/tools/audio/goxlr-utility/default.nix
> @@ -5,34 +5,35 @@
> [...]
> +, openssl
> +, speechd
>  }:
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "goxlr-utility";
> -  version = "1.1.1";
> +  version = "2024-08-06";

Ah, that's interesting, I had seen messages about "if it's not a versioned release you should version with the date the commit is from", but had missed this part:

```
If a package is a commit from a repository without a version assigned, then the version attribute should be the latest upstream version preceding that commit, followed by -unstable- and the date of the (fetched) commit. The date must be in "YYYY-MM-DD" format.
```
