From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyobjc-core: init at 10.3.1
Date: Tue, 24 Sep 2024 08:08:03 +0000
Message-ID: <336801.rc1772864925@nixpkgs.nixlore.dev>
In-Reply-To: <336801.patch.2ddb668beb79@nixpkgs.nixlore.dev>
References: <336801@nixpkgs.nixlore.dev> <336801.patch.2ddb668beb79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336801#discussion_r1772864925
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-core/default.nix b/pkgs/development/python-modules/pyobjc-core/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +  xcodebuild,
> +  cctools,
> +  darwin,
> +}:
> +let
> +  appleSDK = darwin.apple_sdk_11_0;
> +  inherit (appleSDK) MacOSX-SDK objc4;
> +  darwinFrameworks = appleSDK.frameworks;

Can we reduce the shorthands?
