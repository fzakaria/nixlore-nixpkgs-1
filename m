From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] silverbullet: init at 0.7.6
Date: Sun, 25 Feb 2024 12:54:16 +0000
Message-ID: <291346.rc1501815398@nixpkgs.nixlore.dev>
In-Reply-To: <291346.patch.7238c4766920@nixpkgs.nixlore.dev>
References: <291346@nixpkgs.nixlore.dev> <291346.patch.7238c4766920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291346#discussion_r1501815398
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/silverbullet/package.nix b/pkgs/by-name/si/silverbullet/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    url = "https://github.com/silverbulletmd/silverbullet/releases/download/${version}/${pname}.js";
> +    hash = "sha256-IEaflx3bzA48jv+zgXU2xw1nAIJZUWz9EF7qS5KusLU=";
> +  };
> +
> +  nativeBuildInputs = [ ];
> +
> +  buildInputs = [ ];
> +

```suggestion
```
