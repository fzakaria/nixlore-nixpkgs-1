From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.lark-oapi: init at 1.3.6
Date: Fri, 29 Nov 2024 22:58:40 +0000
Message-ID: <355381.rc1863982190@nixpkgs.nixlore.dev>
In-Reply-To: <355381.patch.a7b3d5a43f2f@nixpkgs.nixlore.dev>
References: <355381@nixpkgs.nixlore.dev> <355381.patch.a7b3d5a43f2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355381#discussion_r1863982190
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lark-oapi/default.nix b/pkgs/development/python-modules/lark-oapi/default.nix
> @@ -0,0 +1,38 @@
> +{
> +  lib,
> +  buildPythonPackage,
> +  fetchPypi,
> +  requests,
> +  requests_toolbelt,

```suggestion
  requests-toolbelt,
```
