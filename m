From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdpmake: init at 1.4.1
Date: Sat, 30 Dec 2023 17:56:44 +0000
Message-ID: <276732.rc1438670272@nixpkgs.nixlore.dev>
In-Reply-To: <276732.rc1438432484@nixpkgs.nixlore.dev>
References: <276732@nixpkgs.nixlore.dev> <276732.rc1438432484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276732#discussion_r1438670272
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdpmake/package.nix b/pkgs/by-name/pd/pdpmake/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  doCheck = true;
> +  checkTarget = "test";
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {

Yes, because relying only on pname is now deprecated as it lead to some bugs earlier on.
