From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/acme: Refactor test suite
Date: Sat, 15 Feb 2025 23:09:09 +0000
Message-ID: <378705.rc1957206698@nixpkgs.nixlore.dev>
In-Reply-To: <378705.patch.229640ed3a1d@nixpkgs.nixlore.dev>
References: <378705@nixpkgs.nixlore.dev> <378705.patch.229640ed3a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378705#discussion_r1957206698
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme/dns01.nix b/nixos/tests/acme/dns01.nix
> @@ -0,0 +1,98 @@
> [...]
> +          EXEC_PROPAGATION_TIMEOUT=1
> +          EXEC_SEQUENCE_INTERVAL=1
> +        '';
> +      };
> +    };
> +  };
> +
> +  testScript = { ... }: ''

Style nit again:
```suggestion
  testScript = ''
```
