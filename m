From: "Zaechus" <Zaechus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-staging: 0.82.1 -> 0.82.2
Date: Thu, 08 May 2025 20:52:57 +0000
Message-ID: <405292.rc2080450934@nixpkgs.nixlore.dev>
In-Reply-To: <405292.patch.8060c454233e@nixpkgs.nixlore.dev>
References: <405292@nixpkgs.nixlore.dev> <405292.patch.8060c454233e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405292#discussion_r2080450934
X-GitHub-Login: Zaechus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
> @@ -31,14 +31,14 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "dosbox-staging";
> -  version = "0.82.1";
> +  version = "0.82.2";
>    shortRev = "13441a2";

```suggestion
  shortRev = "050f688";
```
