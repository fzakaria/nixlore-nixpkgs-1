From: "CherryKitten" <CherryKitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotosocial: 0.17.0 -> 0.17.3
Date: Mon, 04 Nov 2024 14:07:49 +0000
Message-ID: <352632.rc1827791087@nixpkgs.nixlore.dev>
In-Reply-To: <352632.rc1827748591@nixpkgs.nixlore.dev>
References: <352632@nixpkgs.nixlore.dev> <352632.rc1827748591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352632#discussion_r1827791087
X-GitHub-Login: CherryKitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/gotosocial.nix b/nixos/tests/web-apps/gotosocial.nix
> @@ -7,17 +7,15 @@
> [...]
>          port = 8081;
> +        db-type = "sqlite";
>        };
>      };
>    };
>  
>    testScript = ''
> -    machine.wait_for_unit("gotosocial.service")

yes, I was tired in the morning and deleted a line too many, thanks for noticing ^^
