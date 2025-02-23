From: "JeremiahSecrist" <JeremiahSecrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lemurs: 0.3.2-unstable-2024-07-24 -> 0.4.0; use versionCheckHook
Date: Sun, 23 Feb 2025 01:49:27 +0000
Message-ID: <384243.rc1966647852@nixpkgs.nixlore.dev>
In-Reply-To: <384243.rc1966567449@nixpkgs.nixlore.dev>
References: <384243@nixpkgs.nixlore.dev> <384243.rc1966567449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384243#discussion_r1966647852
X-GitHub-Login: JeremiahSecrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lemurs/package.nix b/pkgs/by-name/le/lemurs/package.nix
> @@ -30,8 +30,6 @@ rustPlatform.buildRustPackage {
>  
>    passthru.tests.version = testers.testVersion {
>      package = lemurs;
> -    # Package version is now different from the version that lemurs reports itself as.
> -    version = "0.3.2";
>    };

I found an example [here](https://github.com/NixOS/nixpkgs/blob/a8b68f204c3e07fe12133e7ad6e97c758c0f30a1/pkgs/development/libraries/protobuf/generic.nix#L97-L101) that has a example.
