From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goxlr-utility: 1.1.1 -> 1.1.1-unstable-2024-08-06
Date: Thu, 08 Aug 2024 09:00:31 +0000
Message-ID: <332757.rc1709002999@nixpkgs.nixlore.dev>
In-Reply-To: <332757.patch.eb8268e6cb2b@nixpkgs.nixlore.dev>
References: <332757@nixpkgs.nixlore.dev> <332757.patch.eb8268e6cb2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332757#discussion_r1709002999
X-GitHub-Login: SuperSandro2000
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

```suggestion
  version = "1.1.1-unstable-2024-08-06";
```
