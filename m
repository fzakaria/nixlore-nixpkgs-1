From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-rs: 0.7.0 -> 0.7.1
Date: Tue, 19 Nov 2024 17:19:55 +0000
Message-ID: <354419.rc1848759188@nixpkgs.nixlore.dev>
In-Reply-To: <354419.rc1834117176@nixpkgs.nixlore.dev>
References: <354419@nixpkgs.nixlore.dev> <354419.rc1834117176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354419#discussion_r1848759188
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-rs/package.nix b/pkgs/by-name/cl/clash-rs/package.nix
> @@ -24,7 +24,7 @@ rustPlatform.buildRustPackage rec {
>        "rustls-0.23.12" = "sha256-grt94JG44MljRQRooVZbXL4h4XLI1/KoIdwGv03MoIU=";
>        "tokio-rustls-0.26.0" = "sha256-Bmi36j8hbR4kkY/xnHbluaInk+YH5/eTln0VYfHulGA=";
>        "tracing-oslog-0.2.0" = "sha256-JYaCslbVOgsyBhjeBkplPWcjSgFccjr4s6OAGIUu5kg=";
> -      "tuic-1.3.1" = "sha256-WMd+O2UEu0AEI+gNeQtdBhEgIB8LPanoIpMcDAUUWrM=";
> +      "tuic-1.3.1" = "sha256-g1O4uUZZmz5aCHGX7ltTCBAPVf14rYJOYhi6pVVtbXE=";

Could you update this to use https://github.com/NixOS/nixpkgs/pull/349360 instead?
