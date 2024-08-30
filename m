From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] canaille: init at 0.0.56, add module
Date: Fri, 30 Aug 2024 16:46:09 +0000
Message-ID: <333225.rc1739118319@nixpkgs.nixlore.dev>
In-Reply-To: <333225.rc1739078254@nixpkgs.nixlore.dev>
References: <333225@nixpkgs.nixlore.dev> <333225.rc1739078254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333225#discussion_r1739118319
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/canaille/package.nix b/pkgs/by-name/ca/canaille/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +  ];
> +
> +  dependencies = with python.pkgs; [
> +    flask
> +    flask-wtf
> +    pydantic-settings
> +    wtforms
> +  ];

Mmh I see
