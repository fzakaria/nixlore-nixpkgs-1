From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.webgui-jupyter-widgets: init at 0.2.31
Date: Thu, 13 Mar 2025 14:30:04 +0000
Message-ID: <389452.rc1993657939@nixpkgs.nixlore.dev>
In-Reply-To: <389452.patch.41809dcb0b9c@nixpkgs.nixlore.dev>
References: <389452@nixpkgs.nixlore.dev> <389452.patch.41809dcb0b9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389452#discussion_r1993657939
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/webgui-jupyter-widgets/default.nix b/pkgs/development/python-modules/webgui-jupyter-widgets/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  numpy,
> +  jupyterlab-widgets,
> +  ipywidgets,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "webgui-jupyter-widgets";
> +  version = "0.2.31";

```suggestion
  version = "0.2.31";
```
Since this isn't using a tag this is an unstable version
