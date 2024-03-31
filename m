From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python packages updates
Date: Sun, 31 Mar 2024 05:10:52 +0000
Message-ID: <298486.rc1545546094@nixpkgs.nixlore.dev>
In-Reply-To: <298486.patch.963529278d05@nixpkgs.nixlore.dev>
References: <298486@nixpkgs.nixlore.dev> <298486.patch.963529278d05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298486#discussion_r1545546094
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-iso639/default.nix b/pkgs/development/python-modules/python-iso639/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    setuptools
> +    wheel
> +  ];
> +
> +  passthru.optional-dependencies = {
> +    dev = [

No need for this cause it's only used for testing and development.
