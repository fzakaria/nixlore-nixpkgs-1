From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitrise: init at 2.19.0
Date: Fri, 16 Aug 2024 05:43:48 +0000
Message-ID: <332816.rc1719353024@nixpkgs.nixlore.dev>
In-Reply-To: <332816.patch.5a558cc13f11@nixpkgs.nixlore.dev>
References: <332816@nixpkgs.nixlore.dev> <332816.patch.5a558cc13f11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332816#discussion_r1719353024
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitrise/package.nix b/pkgs/by-name/bi/bitrise/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    owner = "bitrise-io";
> +    repo = "bitrise";
> +    rev = version;
> +    hash = "sha256-VjuDeRl/rqA7bdhn9REdxdjRon5WxHkFIveOYNpQqa8=";
> +  };
> +
> +  # many tests rely on writable $HOME/.bitrise and require network access
> +  doCheck = false;

Is it feasible to selectively disable the network tests? Some tests are still better than none
