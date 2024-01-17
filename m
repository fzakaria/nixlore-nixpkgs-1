From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctrld: init at 1.3.3
Date: Wed, 17 Jan 2024 12:23:28 +0000
Message-ID: <275730.rc1455427010@nixpkgs.nixlore.dev>
In-Reply-To: <275730.rc1454217796@nixpkgs.nixlore.dev>
References: <275730@nixpkgs.nixlore.dev> <275730.rc1454217796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275730#discussion_r1455427010
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ctrld.nix b/nixos/modules/services/networking/ctrld.nix
> @@ -0,0 +1,79 @@
> [...]
> +      after = [ "network.target" ];
> +      before = [ "nss-lookup.target" ];
> +      wants = [ "nss-lookup.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +    };
> +  };
> +
> +  meta.maintainers = [ arthsmn ];

Done.
