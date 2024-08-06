From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iroh: 0.21.0 -> 0.22.0
Date: Tue, 06 Aug 2024 16:29:38 +0000
Message-ID: <332745.rc1705822791@nixpkgs.nixlore.dev>
In-Reply-To: <332745.patch.48c269f92685@nixpkgs.nixlore.dev>
References: <332745@nixpkgs.nixlore.dev> <332745.patch.48c269f92685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332745#discussion_r1705822791
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/iroh/default.nix b/pkgs/applications/networking/iroh/default.nix
> @@ -7,16 +7,16 @@
> [...]
>  rustPlatform.buildRustPackage rec {
>    pname = "iroh";
> -  version = "0.21.0";
> +  version = "0.22.0";
>  
>    src = fetchFromGitHub {
>      owner = "n0-computer";
>      repo = pname;

```suggestion
    repo = "iroh";
```
#277994
