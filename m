From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlclient: update description to mention Cendio Thinlinc
Date: Sat, 15 Feb 2025 22:31:48 +0000
Message-ID: <381288.rc1957202344@nixpkgs.nixlore.dev>
In-Reply-To: <381288.patch.13bce6087416@nixpkgs.nixlore.dev>
References: <381288@nixpkgs.nixlore.dev> <381288.patch.13bce6087416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381288#discussion_r1957202344
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlclient/package.nix b/pkgs/by-name/tl/tlclient/package.nix
> @@ -62,7 +62,7 @@ stdenv.mkDerivation (
>      };
>  
>      meta = {
> -      description = "Linux remote desktop client built on open source technology";
> +      description = "Cendio Thinlinc -- Linux remote desktop client built on open source technology";

```suggestion
      description = "Cendio ThinLinc - Linux remote desktop client built on open source technology";
```
