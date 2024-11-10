From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dronecan-gui-tool: init at 1.2.28-unstable-2025-06-17
Date: Sun, 10 Nov 2024 20:11:06 +0000
Message-ID: <310975.rc1835772419@nixpkgs.nixlore.dev>
In-Reply-To: <310975.patch.4a233ffae53c@nixpkgs.nixlore.dev>
References: <310975@nixpkgs.nixlore.dev> <310975.patch.4a233ffae53c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310975#discussion_r1835772419
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/easywebdav/default.nix b/pkgs/development/python-modules/easywebdav/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  build-system = [
> +    setuptools-scm
> +  ];
> +
> +  dependencies = [requests];
> +
> +  doCheck = false;

missing meta
