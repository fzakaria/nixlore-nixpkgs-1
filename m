From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.mitmproxy-macos: 0.4.1 -> 0.5.1, python311Packages.mitmproxy-rs: 0.4.1 -> 0.5.1
Date: Fri, 12 Jan 2024 08:59:42 +0000
Message-ID: <280050.rc1450085066@nixpkgs.nixlore.dev>
In-Reply-To: <280050.patch.44d966418842@nixpkgs.nixlore.dev>
References: <280050@nixpkgs.nixlore.dev> <280050.patch.44d966418842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280050#discussion_r1450085066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy-rs/default.nix b/pkgs/development/python-modules/mitmproxy-rs/default.nix
> @@ -10,21 +10,18 @@
> [...]
>      repo = "mitmproxy_rs";
>      rev = version;
> -    hash = "sha256-Vc7ez/W40CefO2ZLAHot14p478pDPtQor865675vCtI=";
> +    hash = "sha256-nrm1T2yaGVmYsubwNJHPnPDC/A/jYiKVzwBKmuc9MD4=";
>    };
>  
>    cargoDeps = rustPlatform.importCargoLock {
>      lockFile = ./Cargo.lock;

If there are not git dependencies, we don't need to vendor the lockf file.
