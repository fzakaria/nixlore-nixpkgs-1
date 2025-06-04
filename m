From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/encrypted-dns-server: init
Date: Wed, 04 Jun 2025 18:58:06 +0000
Message-ID: <411530.rc2127244093@nixpkgs.nixlore.dev>
In-Reply-To: <411530.rc2121783708@nixpkgs.nixlore.dev>
References: <411530@nixpkgs.nixlore.dev> <411530.rc2121783708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411530#discussion_r2127244093
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/encrypted-dns-server.nix b/nixos/modules/services/networking/encrypted-dns-server.nix
> @@ -0,0 +1,130 @@
> [...]
> +          "~@setuid"
> +          "~@timer"
> +        ];
> +      };
> +    };
> +  };
> +
> +  meta.buildDocsInSandbox = false;

... and ensures that the documentation suggests options available in upstream master - instead of the real currently package release? 

That's intentional wasting users time!?

Where is the improvement here?
