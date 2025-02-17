From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/h2o: module init
Date: Mon, 17 Feb 2025 09:24:12 +0000
Message-ID: <382527.rc1957886039@nixpkgs.nixlore.dev>
In-Reply-To: <382527.patch.2c1a09f1fef5@nixpkgs.nixlore.dev>
References: <382527@nixpkgs.nixlore.dev> <382527.patch.2c1a09f1fef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382527#discussion_r1957886039
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/vhost-options.nix b/nixos/modules/services/web-servers/h2o/vhost-options.nix
> @@ -0,0 +1,129 @@
> [...]
> +                          key-file = "/path/to/ecdsa.key";
> +                          certificate-file = "/path/to/ecdsa.crt";
> +                        }
> +                      ];
> +                    }
> +                  '';
> +            };
> +            extraConfig = mkOption {

```suggestion
            extraSettings = mkOption {
```
