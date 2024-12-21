From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] golem: 1.0.27 -> 1.1.0
Date: Sat, 21 Dec 2024 00:11:43 +0000
Message-ID: <364767.rc1894512709@nixpkgs.nixlore.dev>
In-Reply-To: <364767.rc1893559290@nixpkgs.nixlore.dev>
References: <364767@nixpkgs.nixlore.dev> <364767.rc1893559290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364767#discussion_r1894512709
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/golem/package.nix b/pkgs/by-name/go/golem/package.nix
> @@ -81,6 +81,7 @@ rustPlatform.buildRustPackage rec {
>      changelog = "https://github.com/golemcloud/golem/releases/tag/v${version}";

Cool thanks !
Can you squash the latest commit into the previous one please ?
