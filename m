From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mkdocs-rss-plugin: init at 1.8.0
Date: Wed, 20 Mar 2024 14:20:20 +0000
Message-ID: <277350.rc1532166793@nixpkgs.nixlore.dev>
In-Reply-To: <277350.patch.3e4fb8bf22af@nixpkgs.nixlore.dev>
References: <277350@nixpkgs.nixlore.dev> <277350.patch.3e4fb8bf22af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277350#discussion_r1532166793
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix b/pkgs/development/python-modules/mkdocs-rss-plugin/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "Guts";
> +    repo = "mkdocs-rss-plugin";
> +    rev = "1.8.0";
> +    sha256 = "sha256-rCz1Uk5uqIsnIWw0b1oBsjAO6aK/tpVgqAX/8dVnAGw=";
> +  };
> +
> +
> +  doCheck = false;

The upstream repo contains [tests](https://github.com/Guts/mkdocs-rss-plugin/tree/1.12.1/tests). `pytestCheckHook` could help here.

```text
  nativeCheckInputs = [
    pytestCheckHook
  ];
```
