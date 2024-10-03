From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/authentik: init module, authentik: 2024.6.4 -> 2024.8.3
Date: Thu, 03 Oct 2024 01:02:12 +0000
Message-ID: <345940.rc1785499618@nixpkgs.nixlore.dev>
In-Reply-To: <345940.rc1784926356@nixpkgs.nixlore.dev>
References: <345940@nixpkgs.nixlore.dev> <345940.rc1784926356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345940#discussion_r1785499618
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/drf-orjson-renderer/default.nix b/pkgs/development/python-modules/drf-orjson-renderer/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchzip {
> +    url = "https://files.pythonhosted.org/packages/4d/3e/5cc16467d91087bf883cdbeb52a06f3a6fa59563ad09b9b84bac72d68716/drf_orjson_renderer-1.7.3.tar.gz";
> +    hash = "sha256-KOR5GW30Oj8f6houoLHnTi4ZJt9n6o1a66CcApfCTJ4=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  doCheck = false; # Tests are broken upstream

Seems like they know about it: https://github.com/brianjbuck/drf_orjson_renderer/pull/26
