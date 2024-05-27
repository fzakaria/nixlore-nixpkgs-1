From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] letterpress: init at 2.1
Date: Mon, 27 May 2024 17:45:59 +0000
Message-ID: <313689.rc1616294291@nixpkgs.nixlore.dev>
In-Reply-To: <313689.patch.1d6594959f2e@nixpkgs.nixlore.dev>
References: <313689@nixpkgs.nixlore.dev> <313689.patch.1d6594959f2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313689#discussion_r1616294291
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/letterpress/package.nix b/pkgs/by-name/le/letterpress/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  ];
> +
> +  dependencies = with python3Packages; [
> +    pillow
> +    pygobject3
> +  ];
> +
> +  format = "other";

```suggestion
  pyproject = false; # built by meson
```

Small suggestion, as `format = "other"` seems deprecated.
