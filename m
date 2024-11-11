From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pcre2-py: init at 0.4.0
Date: Mon, 11 Nov 2024 17:33:31 +0000
Message-ID: <330193.rc1837002256@nixpkgs.nixlore.dev>
In-Reply-To: <330193.patch.a6fd49dbc1c3@nixpkgs.nixlore.dev>
References: <330193@nixpkgs.nixlore.dev> <330193.patch.a6fd49dbc1c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330193#discussion_r1837002256
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pcre2-py/default.nix b/pkgs/development/python-modules/pcre2-py/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  version = "0.4.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "grtetrault";
> +    repo = "pcre2.py";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-NPpI3IWg58num0MZjlEam37Qz9D3dDMhFjfVXB8ugOg=";

```suggestion
    hash = "sha256-mivw+IITO6GTj3OnoE+nb4K2nZQRWk8OWWXIGnIYn/o=";
```
