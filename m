From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.faster-whisper: 1.1.0 -> 1.1.1
Date: Thu, 09 Jan 2025 18:19:28 +0000
Message-ID: <372406.rc1909260226@nixpkgs.nixlore.dev>
In-Reply-To: <372406.patch.7a15743b54c6@nixpkgs.nixlore.dev>
References: <372406@nixpkgs.nixlore.dev> <372406.patch.7a15743b54c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372406#discussion_r1909260226
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15538,14 +15544,6 @@ self: super: with self; {
> [...]
>  
> -  standard-aifc = callPackage ../development/python-modules/standard-aifc { };
> -
> -  standard-chunk = callPackage ../development/python-modules/standard-chunk { };
> -
> -  standard-imghdr = callPackage ../development/python-modules/standard-imghdr { };
> -
> -  standard-telnetlib = callPackage ../development/python-modules/standard-telnetlib { };

But https://pypi.org/project/standard-telnetlib/ does exist ...
