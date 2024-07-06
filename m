From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftbar: 1.4.3 -> 2.0.0
Date: Sat, 06 Jul 2024 18:18:06 +0000
Message-ID: <324145.rc1667402816@nixpkgs.nixlore.dev>
In-Reply-To: <324145.patch.8f926ea5ed07@nixpkgs.nixlore.dev>
References: <324145@nixpkgs.nixlore.dev> <324145.patch.8f926ea5ed07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324145#discussion_r1667402816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/swiftbar/default.nix b/pkgs/os-specific/darwin/swiftbar/default.nix
> @@ -41,5 +43,6 @@ stdenvNoCC.mkDerivation rec {
>      platforms = platforms.darwin;
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
>      maintainers = with maintainers; [ matteopacini ];
> +    hydraPlatforms = [ ];

Whats your motivation to set this?
