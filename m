From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octodns: init at 1.4.0
Date: Mon, 16 Oct 2023 04:07:57 +0000
Message-ID: <261266.rc1360082976@nixpkgs.nixlore.dev>
In-Reply-To: <261266@nixpkgs.nixlore.dev>
References: <261266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261266#discussion_r1360082976
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/octodns/package.nix b/pkgs/by-name/oc/octodns/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    fqdn
> +    idna
> +    natsort
> +    python-dateutil
> +    pyyaml
> +    six
> +  ];
> +

Can we enable tests using `pytestCheckHook`?
