From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.dearpygui: init at 2.1.1
Date: Tue, 15 Jul 2025 21:31:10 +0000
Message-ID: <425530.rc2208742749@nixpkgs.nixlore.dev>
In-Reply-To: <425530.patch.8e943d9beeb0@nixpkgs.nixlore.dev>
References: <425530@nixpkgs.nixlore.dev> <425530.patch.8e943d9beeb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425530#discussion_r2208742749
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250715213110.AxShMRcXeh7P-MsZZlmUMlbDRgKGX-b2BxlJdBzfToM@z>

> diff --git a/pkgs/development/python-modules/dearpygui/default.nix b/pkgs/development/python-modules/dearpygui/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-RCViLK66/NnU/8rAnkjTOJhGw+SuvMnwMk6JRnylGdM=";
> +    fetchSubmodules = true;
> +    deepClone = true;
> +  };
> +
> +  build-system = [
> +    setuptools

I'm pretty sure that `build-system` ist better than `nativeBuildInputs`
