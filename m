From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.fasthtml: 0.2.1; python312Packages.fastlite: 0.0.7; python312Packages.sqlite-minutils: init 3.36.0.post4-unstable-2024-07-22
Date: Thu, 01 Aug 2024 00:41:27 +0000
Message-ID: <331387.rc1699247982@nixpkgs.nixlore.dev>
In-Reply-To: <331387.patch.8bf11ecf2ce9@nixpkgs.nixlore.dev>
References: <331387@nixpkgs.nixlore.dev> <331387.patch.8bf11ecf2ce9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331387#discussion_r1699247982
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4222,7 +4222,9 @@ self: super: with self; {
>  
>    fastentrypoints = callPackage ../development/python-modules/fastentrypoints { };
>  
> -  faster-whisper = callPackage ../development/python-modules/faster-whisper { };
> +  faster-whisper = callpackage ../development/python-modules/faster-whisper { };

Typo here?
```suggestion
  faster-whisper = callPackage ../development/python-modules/faster-whisper { };
```
