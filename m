From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {wlroots_0_17, tinywl, dwl, waybox, wio}: update
Date: Fri, 01 Dec 2023 18:59:47 +0000
Message-ID: <269359.rc1412471938@nixpkgs.nixlore.dev>
In-Reply-To: <269359.patch.55037435f8ba@nixpkgs.nixlore.dev>
References: <269359@nixpkgs.nixlore.dev> <269359.patch.55037435f8ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269359#discussion_r1412471938
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32643,6 +32643,7 @@ with pkgs;
>    inherit (callPackages ../development/libraries/wlroots {})
>      wlroots_0_15

Can we upgrade wlroots everywhere to drop wlroots_0_15 ?
