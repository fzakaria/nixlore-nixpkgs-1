From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octodns: init at 1.4.0
Date: Mon, 16 Oct 2023 04:16:16 +0000
Message-ID: <261266.rc1360086101@nixpkgs.nixlore.dev>
In-Reply-To: <261266@nixpkgs.nixlore.dev>
References: <261266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261266#discussion_r1360086101
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/octodns-hetzner/default.nix b/pkgs/development/python-modules/octodns-hetzner/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    pyyaml
> +    requests
> +    six
> +    urllib3
> +  ];
> +
> +  pythonImportsCheck = [ "octodns_hetzner" ];
> +

Could you please enable checkPhase?
