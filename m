From: "louis-thevenet" <louis-thevenet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: 0.11.9 -> 0.13.2
Date: Thu, 07 Aug 2025 16:49:39 +0000
Message-ID: <423662.rc2260888007@nixpkgs.nixlore.dev>
In-Reply-To: <423662.patch.b9b371c2e1f6@nixpkgs.nixlore.dev>
References: <423662@nixpkgs.nixlore.dev> <423662.patch.b9b371c2e1f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423662#discussion_r2260888007
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -8,16 +8,22 @@
>  }:
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "television";
> -  version = "0.11.9";
> +  version = "0.12.4";

```suggestion
  version = "0.13.2";
```
