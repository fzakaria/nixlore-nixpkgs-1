From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tetris: init at 0.1.6
Date: Wed, 19 Feb 2025 14:43:08 +0000
Message-ID: <383351.rc1961812822@nixpkgs.nixlore.dev>
In-Reply-To: <383351.rc1961780270@nixpkgs.nixlore.dev>
References: <383351@nixpkgs.nixlore.dev> <383351.rc1961780270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383351#discussion_r1961812822
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tetris/package.nix b/pkgs/by-name/te/tetris/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    vty-crossplatform,
> +    mtl,
> +    extra,
> +  }:
> +  mkDerivation {
> +    pname = "tetris";
> +    version = "0.1.6";
> +    src = fetchgit {

Done
