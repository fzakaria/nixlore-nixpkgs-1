From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.aiohasupervisor: 0.3.0 -> 0.3.1
Date: Tue, 06 May 2025 15:29:03 +0000
Message-ID: <398161.rc2075733486@nixpkgs.nixlore.dev>
In-Reply-To: <398161.patch.b5f94080f655@nixpkgs.nixlore.dev>
References: <398161@nixpkgs.nixlore.dev> <398161.patch.b5f94080f655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398161#discussion_r2075733486
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohasupervisor/default.nix b/pkgs/development/python-modules/aiohasupervisor/default.nix
> @@ -17,7 +17,7 @@
>  
>  buildPythonPackage rec {
>    pname = "aiohasupervisor";
> -  version = "0.3.0";
> +  version = "0.3.1b1";

```suggestion
  version = "0.3.1";
```
