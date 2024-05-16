From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twm: 0.9.0 -> 0.9.1, add updateScript
Date: Thu, 16 May 2024 21:35:22 +0000
Message-ID: <312304.rc1604066655@nixpkgs.nixlore.dev>
In-Reply-To: <312304.patch.73861211016f@nixpkgs.nixlore.dev>
References: <312304@nixpkgs.nixlore.dev> <312304.patch.73861211016f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312304#discussion_r1604066655
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/twm/default.nix b/pkgs/tools/misc/twm/default.nix
> @@ -5,24 +5,27 @@
> [...]
>  rustPlatform.buildRustPackage rec {
>    pname = "twm";
> -  version = "0.9.0";
> +  version = "0.9.1";
>  
>    src = fetchFromGitHub {
>      owner = "vinnymeller";
>      repo = pname;

There is a preference to avoid such use of `pname` (see #277994)
```suggestion
    repo = "twm";
```
