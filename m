From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.{gdsfactory,kfactory,klayout,rectangle-packer,rectpack,ruamel-yaml-string}: init
Date: Thu, 16 Jan 2025 16:20:12 +0000
Message-ID: <355506.rc1918841093@nixpkgs.nixlore.dev>
In-Reply-To: <355506.rc1916796693@nixpkgs.nixlore.dev>
References: <355506@nixpkgs.nixlore.dev> <355506.rc1916796693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355506#discussion_r1918841093
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gdsfactory/default.nix b/pkgs/development/python-modules/gdsfactory/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    jsondiff
> +    jsonschema
> +    pytestCheckHook
> +    pytest-regressions
> +  ];
> +

There is a new version, but it requires `pyglet<2` while we do have 2.0.10. So, I'll add the `RelaxDeps`.
