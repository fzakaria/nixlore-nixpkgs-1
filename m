From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cd2netmd-gui: init at 2.1.4
Date: Fri, 25 Apr 2025 19:50:09 +0000
Message-ID: <398002.rc2060805215@nixpkgs.nixlore.dev>
In-Reply-To: <398002.patch.31f974a196be@nixpkgs.nixlore.dev>
References: <398002@nixpkgs.nixlore.dev> <398002.patch.31f974a196be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398002#discussion_r2060805215
X-GitHub-Login: 0xda157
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

again unclear on only vs plus
