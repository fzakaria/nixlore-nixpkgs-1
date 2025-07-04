From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] easysnap: 0-unstable-2022-06-03 -> 0-unstable-2025-05-20
Date: Fri, 04 Jul 2025 18:29:17 +0000
Message-ID: <409152.rc2185915932@nixpkgs.nixlore.dev>
In-Reply-To: <409152.patch.9e99dd7749f5@nixpkgs.nixlore.dev>
References: <409152@nixpkgs.nixlore.dev> <409152.patch.9e99dd7749f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409152#discussion_r2185915932
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easysnap/package.nix b/pkgs/by-name/ea/easysnap/package.nix
> @@ -7,13 +7,13 @@
>  
>  stdenv.mkDerivation {
>    pname = "easysnap";
> -  version = "unstable-2022-06-03";
> +  version = "unstable-2025-05-20";

version needs to start with a number, so:

```suggestion
  version = "0-unstable-2025-05-20";
```
