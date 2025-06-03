From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/encrypted-dns-server: init
Date: Tue, 03 Jun 2025 09:25:55 +0000
Message-ID: <411530.rc2123254805@nixpkgs.nixlore.dev>
In-Reply-To: <411530.rc2121783708@nixpkgs.nixlore.dev>
References: <411530@nixpkgs.nixlore.dev> <411530.rc2121783708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411530#discussion_r2123254805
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

build fails explicitly without sandbox, revert:

   > Rebuild your configuration with `--show-trace` to find the offending location. Remove the references to restricted arguments (eg by escaping their antiquotations or adding a `defaultText`) or disable the sandboxed build for the failing module by setting `meta.buildDocsInSandbox = false`.
       >
