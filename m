From: "pizzapim" <pizzapim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gatus: init module
Date: Thu, 19 Sep 2024 03:55:39 +0000
Message-ID: <294469.rc1766112391@nixpkgs.nixlore.dev>
In-Reply-To: <294469.rc1765593205@nixpkgs.nixlore.dev>
References: <294469@nixpkgs.nixlore.dev> <294469.rc1765593205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294469#discussion_r1766112391
X-GitHub-Login: pizzapim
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

The comment is to instruct treesitter about the language inside the comment, but I see this is not compatible with formatting :(
