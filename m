From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plausible, nixos/plausible: Add `listenAddress` option
Date: Sun, 12 Nov 2023 11:29:20 +0000
Message-ID: <266702.rc1390388983@nixpkgs.nixlore.dev>
In-Reply-To: <266702.patch.65a471717c53@nixpkgs.nixlore.dev>
References: <266702@nixpkgs.nixlore.dev> <266702.patch.65a471717c53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266702#discussion_r1390388983
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -11,13 +11,6 @@ in {
>  
>      package = mkPackageOptionMD pkgs "plausible" { };
>  
> -    releaseCookiePath = mkOption {

Should we add `mkRemovedOptionModule` for this option?
