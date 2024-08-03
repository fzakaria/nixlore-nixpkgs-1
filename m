From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugit: init at 5.8
Date: Sat, 03 Aug 2024 00:16:50 +0000
Message-ID: <330925.rc1702415600@nixpkgs.nixlore.dev>
In-Reply-To: <330925.patch.9f1bc42ec8c3@nixpkgs.nixlore.dev>
References: <330925@nixpkgs.nixlore.dev> <330925.patch.9f1bc42ec8c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330925#discussion_r1702415600
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ug/ugit/package.nix b/pkgs/by-name/ug/ugit/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  buildInputs = [
> +    fzf
> +    curl
> +    bash
> +    ncurses
> +  ];
> +  propagatedBuildInputs = [ git ];

nit:
```suggestion
  ];

  propagatedBuildInputs = [ git ];
```
