From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.ossapi: init at 5.2.1
Date: Thu, 19 Jun 2025 12:42:02 +0000
Message-ID: <412122.rc2156932723@nixpkgs.nixlore.dev>
In-Reply-To: <412122.rc2156904458@nixpkgs.nixlore.dev>
References: <412122@nixpkgs.nixlore.dev> <412122.rc2156904458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412122#discussion_r2156932723
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ossapi/default.nix b/pkgs/development/python-modules/ossapi/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    repo = "ossapi";
> +    tag = "v${version}";
> +    hash = "sha256-eCq+NbDYoJ5y1ZC4RfVJUTYcT9AOLU1mtgpZkcSYZG8=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel

I think it comes with our python "building" environment.
