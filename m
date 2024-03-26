From: "ViZiD" <ViZiD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.typing-validation: init at 1.2.11
Date: Tue, 26 Mar 2024 10:59:18 +0000
Message-ID: <298613.rc1539010248@nixpkgs.nixlore.dev>
In-Reply-To: <298613.rc1538618607@nixpkgs.nixlore.dev>
References: <298613@nixpkgs.nixlore.dev> <298613.rc1538618607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298613#discussion_r1539010248
X-GitHub-Login: ViZiD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typing-validation/default.nix b/pkgs/development/python-modules/typing-validation/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  build-system = [
> +    setuptools-scm
> +  ];
> +
> +  dependencies = [
> +    numpy
> +    typing-extensions

> Yes, this package can be used for numpy, but it is not a required dependency. So that we don't add it to the dependencies. https://github.com/hashberg-io/typing-validation/blob/26de9324d98aa908e6767973325bd8d73aa541bb/setup.cfg#L31-L32

On python 3.12 module not working without typing-extensions....
`ModuleNotFoundError: No module named 'typing_extensions'`
