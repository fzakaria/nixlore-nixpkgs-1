From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.array-record: 0.7.1 -> 0.7.2
Date: Thu, 01 May 2025 20:44:06 +0000
Message-ID: <403326.rc2070781357@nixpkgs.nixlore.dev>
In-Reply-To: <403326.rc2070755620@nixpkgs.nixlore.dev>
References: <403326@nixpkgs.nixlore.dev> <403326.rc2070755620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403326#discussion_r2070781357
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/array-record/default.nix b/pkgs/development/python-modules/array-record/default.nix
> @@ -11,10 +11,10 @@
> [...]
>  buildPythonPackage rec {
>    pname = "array-record";
> -  version = "0.7.1";
> +  version = "0.7.2";
>    format = "wheel";
>  
> -  disabled = pythonOlder "3.10" || pythonAtLeast "3.13";
> +  # disabled = pythonOlder "3.10" || pythonAtLeast "3.13";

Oops, missed this one. Fixed.
