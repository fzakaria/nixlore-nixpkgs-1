From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.markitdown: init at 0-unstable-2024-12-18
Date: Tue, 17 Dec 2024 22:51:02 +0000
Message-ID: <365681.rc1889340238@nixpkgs.nixlore.dev>
In-Reply-To: <365681.rc1889339368@nixpkgs.nixlore.dev>
References: <365681@nixpkgs.nixlore.dev> <365681.rc1889339368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365681#discussion_r1889340238
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mammoth/default.nix b/pkgs/development/python-modules/mammoth/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    funk
> +    pytestCheckHook
> +    spur
> +    tempman
> +  ];
> +
> +  disabledTestPaths = [
> +    "tests/cli_tests.py"

Yes. It basically requires the `mammoth` bin to be available.
