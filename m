From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.dearpygui: init at 2.1.1
Date: Wed, 16 Jul 2025 00:03:04 +0000
Message-ID: <425530.rc2208928543@nixpkgs.nixlore.dev>
In-Reply-To: <425530.rc2208742749@nixpkgs.nixlore.dev>
References: <425530@nixpkgs.nixlore.dev> <425530.rc2208742749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425530#discussion_r2208928543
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

> It's challenging to feel respected when I dedicate over five hours to a package declaration, only to receive feedback in a review that dismisses it as 'you can change it. But it's also just a matter of interpretation.

I'm sorry, it wasn't my intention at all to come across disrespectful. 

> only to receive feedback in a review that dismisses it as 'you can change it. But it's also just a matter of interpretation.'

The problem is that there is no one way to do things; I'm not that experienced of a maintainer and therefore do not dare having too strong of an opinion on things like this.
