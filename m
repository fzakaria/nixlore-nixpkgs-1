From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/synapse: implement more advanced integration test
Date: Sun, 14 Jun 2026 19:43:50 +0000
Message-ID: <400845.rc3410122188@nixpkgs.nixlore.dev>
In-Reply-To: <400845.patch.988d274a1cb5@nixpkgs.nixlore.dev>
References: <400845@nixpkgs.nixlore.dev> <400845.patch.988d274a1cb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400845#discussion_r3410122188
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/rust-federation-tester.nix b/nixos/modules/services/matrix/rust-federation-tester.nix
> @@ -0,0 +1,145 @@
> [...]
> +              Address the API server should listen on.
> +            '';
> +          };
> +        };
> +      };
> +
> +      description = ''
> +        Settings representing the values in `config.yaml` of the package.

```suggestion
        Settings representing the values in {flle}`config.yaml` of the service.
        
        Refer to [`config.yaml.example`] for supported values.
        
        [`config.yaml.example`]: https://github.com/MTRNord/rust-federation-tester/blob/main/config.yaml.example
```
