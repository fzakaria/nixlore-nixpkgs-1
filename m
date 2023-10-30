From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airlift: init at 0.3.0
Date: Mon, 30 Oct 2023 08:36:38 +0000
Message-ID: <264166.rc1375849677@nixpkgs.nixlore.dev>
In-Reply-To: <264166.rc1375467114@nixpkgs.nixlore.dev>
References: <264166@nixpkgs.nixlore.dev> <264166.rc1375467114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264166#discussion_r1375849677
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/airlift/default.nix b/pkgs/development/python-modules/airlift/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    hiyapyco
> +    jinja2
> +    dotmap
> +    requests
> +    kubernetes-helm
> +    kind
> +    docker
> +  ];

OK, then, could you please add `pythonImportsCheck` for a simple check?
