From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argo-expr: init at 1.1.3
Date: Tue, 05 Nov 2024 15:17:15 +0000
Message-ID: <353548.rc1829539874@nixpkgs.nixlore.dev>
In-Reply-To: <353548.patch.3047da7e8640@nixpkgs.nixlore.dev>
References: <353548@nixpkgs.nixlore.dev> <353548.patch.3047da7e8640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353548#discussion_r1829539874
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argo-expr/package.nix b/pkgs/by-name/ar/argo-expr/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "blacha";
> +    repo = "argo-expr";
> +    rev = "v${version}";
> +    sha256 = "sha256-XQnPFzT3PRmKeAQXLzBE5R2VvXotzxmsq+u9u5iE1QA=";
> +  };
> +
> +  vendorHash = "sha256-HGmJVxmAj9ijsWX+qJ7J9l3uO7WvXtRU2gvx2G7N7/M=";
> +

```suggestion

  ldflags = [ "-X main.Version=v${version}" ];

```

See https://github.com/blacha/argo-expr/blob/c7266f051ba28576de4db10555b0aad45b95003b/main.go#L23
