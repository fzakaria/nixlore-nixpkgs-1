From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cd2netmd-gui: init at 2.1.4
Date: Sat, 26 Apr 2025 05:26:32 +0000
Message-ID: <398002.rc2061174530@nixpkgs.nixlore.dev>
In-Reply-To: <398002.rc2060805215@nixpkgs.nixlore.dev>
References: <398002@nixpkgs.nixlore.dev> <398002.rc2060805215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398002#discussion_r2061174530
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netmdplusplus/package.nix b/pkgs/by-name/ne/netmdplusplus/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  passthru.tests.pkg-config = testers.hasPkgConfigModules {
> +    package = finalAttrs.finalPackage;
> +  };
> +
> +  meta = {
> +    description = "C++ library for transferring audio to NetMD";
> +    license = lib.licenses.gpl3Plus;

@Jo2003, it's a little unclear between source code comments and the `LICENSE` file—is libnetmd++ as a standalone library (separate from NetMD Wizard) supposed to be LGPL 2.1+, GPL 3 only, or GPL 3+?
