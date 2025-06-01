From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/55] llm: re-add `withPlugins`, add many plugins, 0.25 -> 0.26
Date: Sun, 01 Jun 2025 09:12:18 +0000
Message-ID: <411459.rc2118920437@nixpkgs.nixlore.dev>
In-Reply-To: <411459.patch.42fa505cf79a@nixpkgs.nixlore.dev>
References: <411459@nixpkgs.nixlore.dev> <411459.patch.42fa505cf79a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411459#discussion_r2118920437
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llm-hacker-news/default.nix b/pkgs/development/python-modules/llm-hacker-news/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +
> +  build-system = [
> +    setuptools
> +    llm
> +  ];
> +  dependencies = [ ];
> +

Please remove.
