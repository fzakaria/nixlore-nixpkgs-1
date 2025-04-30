From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olympus{,-unwrapped}: init at 25.04.20.01
Date: Wed, 30 Apr 2025 01:16:01 +0000
Message-ID: <309327.rc2067703266@nixpkgs.nixlore.dev>
In-Reply-To: <309327.r2805485829@nixpkgs.nixlore.dev>
References: <309327@nixpkgs.nixlore.dev> <309327.r2805485829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309327#discussion_r2067703266
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/olympus/unwrapped.nix b/pkgs/by-name/ol/olympus/unwrapped.nix
> @@ -0,0 +1,106 @@
> +{

This file should be in `pkgs/by-name/ol/olympus-unwrapped/package.nix` so that it is globally accessible outside of the wrapper. Then you can remove the `callPackage` invocation in the `olympus/package.nix` file
