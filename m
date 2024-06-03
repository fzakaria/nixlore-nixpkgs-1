From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azote: init at 1.12.9
Date: Mon, 03 Jun 2024 01:53:24 +0000
Message-ID: <315453.rc1623708639@nixpkgs.nixlore.dev>
In-Reply-To: <315453.rc1623483114@nixpkgs.nixlore.dev>
References: <315453@nixpkgs.nixlore.dev> <315453.rc1623483114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315453#discussion_r1623708639
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azote/package.nix b/pkgs/by-name/az/azote/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +          with python3.pkgs;
> +          [
> +            pygobject3
> +            pillow
> +            send2trash
> +          ]
> +        )
> +      } \

the multiline style is formatted by nixfmt
