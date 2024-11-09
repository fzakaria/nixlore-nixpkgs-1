From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Sat, 09 Nov 2024 08:31:14 +0000
Message-ID: <349360.rc1835316922@nixpkgs.nixlore.dev>
In-Reply-To: <349360.rc1834074350@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev> <349360.rc1834074350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#discussion_r1835316922
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -36,6 +37,7 @@
>  , cargoDepsHook ? ""
>  , buildType ? "release"
>  , meta ? {}
> +, useCustomVendorFetcher ? false

```suggestion
, useFetchCargoVendor ? false
```
