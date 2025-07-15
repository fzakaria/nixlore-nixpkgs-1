From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.dearpygui: init at 2.1.1
Date: Tue, 15 Jul 2025 21:46:19 +0000
Message-ID: <425530.rc2208773760@nixpkgs.nixlore.dev>
In-Reply-To: <425530.rc2208742749@nixpkgs.nixlore.dev>
References: <425530@nixpkgs.nixlore.dev> <425530.rc2208742749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425530#discussion_r2208773760
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

@emaryn was I wrong suggesting this?
