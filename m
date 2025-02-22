From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lemurs: 0.3.2-unstable-2024-07-24 -> 0.4.0; use versionCheckHook
Date: Sat, 22 Feb 2025 17:46:56 +0000
Message-ID: <384243.rc1966567449@nixpkgs.nixlore.dev>
In-Reply-To: <384243.patch.b124d8ceaf00@nixpkgs.nixlore.dev>
References: <384243@nixpkgs.nixlore.dev> <384243.patch.b124d8ceaf00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384243#discussion_r1966567449
X-GitHub-Login: ethancedwards8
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

you can probably just use versionCheckHook
