From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.webgui-jupyter-widgets: init at 0.2.31
Date: Thu, 13 Mar 2025 14:35:17 +0000
Message-ID: <389452.rc1993668044@nixpkgs.nixlore.dev>
In-Reply-To: <389452.rc1993657939@nixpkgs.nixlore.dev>
References: <389452@nixpkgs.nixlore.dev> <389452.rc1993657939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389452#discussion_r1993668044
X-GitHub-Login: qbisi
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

by the way, the github source has been stopped for update for 11 months while the latest version on pypi is 0.2.37, seems like the author did not upgrade the github source, No where to find the lateset source code
