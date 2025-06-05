From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_dovi-tool:_2.2.0_=E2=86=92_2.3.1?=
Date: Thu, 05 Jun 2025 05:08:54 +0000
Message-ID: <414116.rc2127962932@nixpkgs.nixlore.dev>
In-Reply-To: <414116.rc2127839250@nixpkgs.nixlore.dev>
References: <414116@nixpkgs.nixlore.dev> <414116.rc2127839250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414116#discussion_r2127962932
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovi-tool/package.nix b/pkgs/by-name/do/dovi-tool/package.nix
> @@ -10,17 +10,17 @@
> [...]
>      owner = "quietvoid";
>      repo = "dovi_tool";
>      tag = finalAttrs.version;
> -    hash = "sha256-z783L6gBr9o44moKYZGwymWEMp5ZW7yOhZcpvbznXK4=";
> +    hash = "sha256-CsF/KgY4D2pBXYzm6FtJt2xo7mSLt3JGkvajRYA4MWA=";
>    };
>  
>    useFetchCargoVendor = true;

Thanks, I removed  `useFetchCargoVendor` and added some fixes for Darwin.
