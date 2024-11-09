From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/juicity: init
Date: Sat, 09 Nov 2024 11:47:25 +0000
Message-ID: <296972.rc1835346520@nixpkgs.nixlore.dev>
In-Reply-To: <296972.patch.3880943fef98@nixpkgs.nixlore.dev>
References: <296972@nixpkgs.nixlore.dev> <296972.patch.3880943fef98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296972#discussion_r1835346520
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/juicity.nix b/nixos/tests/juicity.nix
> @@ -0,0 +1,46 @@
> [...]
> +                  "private_key": "/run/credentials/juicity-test.service/key",
> +                  "congestion_control": "bbr",
> +                  "log_level": "info"
> +                }
> +              ''
> +            );
> +          }
> +        ];

```suggestion
          };
```
