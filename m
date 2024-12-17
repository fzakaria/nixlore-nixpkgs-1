From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.markitdown: init at 0-unstable-2024-12-18
Date: Tue, 17 Dec 2024 01:00:15 +0000
Message-ID: <365681.rc1887761029@nixpkgs.nixlore.dev>
In-Reply-To: <365681.patch.cd4dff895ef3@nixpkgs.nixlore.dev>
References: <365681@nixpkgs.nixlore.dev> <365681.patch.cd4dff895ef3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365681#discussion_r1887761029
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mammoth/default.nix b/pkgs/development/python-modules/mammoth/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    spur
> +    tempman
> +  ];
> +
> +  disabledTestPaths = [
> +    "tests/cli_tests.py"
> +  ];
> +

`passthru.updateScripts = gitUpdater { rev-prefix = "v"; }`
