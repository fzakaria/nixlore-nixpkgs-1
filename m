From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyhik: init at 0.3.2
Date: Tue, 11 Mar 2025 10:53:40 +0000
Message-ID: <369691.rc1988967027@nixpkgs.nixlore.dev>
In-Reply-To: <369691.patch.85f5ec38cf8b@nixpkgs.nixlore.dev>
References: <369691@nixpkgs.nixlore.dev> <369691.patch.85f5ec38cf8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369691#discussion_r1988967027
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyhik/default.nix b/pkgs/development/python-modules/pyhik/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    pydispatcher
> +    requests
> +  ];
> +

Please put a comment why the tests are disabled. (Hardware required?)
