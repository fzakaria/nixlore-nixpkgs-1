From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.schedula: init at 1.5.62
Date: Tue, 01 Jul 2025 22:10:27 +0000
Message-ID: <421536.rc2178619343@nixpkgs.nixlore.dev>
In-Reply-To: <421536.patch.da8064088300@nixpkgs.nixlore.dev>
References: <421536@nixpkgs.nixlore.dev> <421536.patch.da8064088300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421536#discussion_r2178619343
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/schedula/default.nix b/pkgs/development/python-modules/schedula/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +  graphviz,
> +  multiprocess,
> +  regex,
> +  requests,
> +  sphinx,
> +  sphinx-click,
> +
> +  # nativeCheckInputs

```suggestion
  # tests
```
