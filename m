From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] authentik: 2024.6.4 -> 2024.12.1
Date: Tue, 10 Dec 2024 14:28:26 +0000
Message-ID: <363930.rc1878201760@nixpkgs.nixlore.dev>
In-Reply-To: <363930.patch.6c5c370f5ea4@nixpkgs.nixlore.dev>
References: <363930@nixpkgs.nixlore.dev> <363930.patch.6c5c370f5ea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363930#discussion_r1878201760
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/drf-orjson-renderer/default.nix b/pkgs/development/python-modules/drf-orjson-renderer/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "drf-orjson-renderer";
> +  version = "1.7.3";
> +  pyproject = true;
> +
> +  src = fetchzip {
> +    url = "https://files.pythonhosted.org/packages/4d/3e/5cc16467d91087bf883cdbeb52a06f3a6fa59563ad09b9b84bac72d68716/drf_orjson_renderer-1.7.3.tar.gz";
> +    hash = "sha256-KOR5GW30Oj8f6houoLHnTi4ZJt9n6o1a66CcApfCTJ4=";
> +  };

Can we either use fetchPypi or fetchFromGitHub?
