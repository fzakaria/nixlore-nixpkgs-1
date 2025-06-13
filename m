From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s-search: init at 0.7.2
Date: Fri, 13 Jun 2025 09:20:28 +0000
Message-ID: <416090.rc2144579738@nixpkgs.nixlore.dev>
In-Reply-To: <416090.patch.4d7602b96302@nixpkgs.nixlore.dev>
References: <416090@nixpkgs.nixlore.dev> <416090.patch.4d7602b96302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416090#discussion_r2144579738
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s-/s-search/package.nix b/pkgs/by-name/s-/s-search/package.nix
> @@ -0,0 +1,51 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  testers,
> +  s-search,

why is this package passed to itself?  how does this work?

i see this has been used in `testers.testVersion.package` but i have not seen this recursion in any other package.
