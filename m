From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gatus: init module
Date: Wed, 18 Sep 2024 19:31:51 +0000
Message-ID: <294469.rc1765593205@nixpkgs.nixlore.dev>
In-Reply-To: <294469.patch.f1daa46d4547@nixpkgs.nixlore.dev>
References: <294469@nixpkgs.nixlore.dev> <294469.patch.f1daa46d4547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294469#discussion_r1765593205
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gatus.nix b/nixos/tests/gatus.nix
> @@ -0,0 +1,33 @@
> [...]
> +                "[STATUS] == 200"
> +              ];
> +            }];
> +          };
> +        };
> +      };
> +
> +    testScript = /*python*/ ''

Remove the comment.
