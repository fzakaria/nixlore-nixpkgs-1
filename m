From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s-search: init at 0.7.2
Date: Fri, 13 Jun 2025 09:45:56 +0000
Message-ID: <416090.rc2144643669@nixpkgs.nixlore.dev>
In-Reply-To: <416090.rc2144579738@nixpkgs.nixlore.dev>
References: <416090@nixpkgs.nixlore.dev> <416090.rc2144579738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416090#discussion_r2144643669
X-GitHub-Login: yzx9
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

hah, I think it's common to refer package itself in the tests.

https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+testVersion+package&type=code

Or we can choose finalAttrs.finalPackage
