From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pennylane: init at 0.43.2
Date: Thu, 01 Jan 2026 19:31:50 +0000
Message-ID: <415364.rc2656567603@nixpkgs.nixlore.dev>
In-Reply-To: <415364.rc2653089051@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev> <415364.rc2653089051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364#discussion_r2656567603
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diastatic-malt/default.nix b/pkgs/development/python-modules/diastatic-malt/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  dependencies = [
> +    astunparse
> +    gast
> +    termcolor
> +  ];
> +
> +  pythonImportsCheck = [ "malt" ];
> +

I only see seven affected files: https://github.com/search?q=repo%3APennyLaneAI%2Fdiastatic-malt%20%22imp.%22&type=code

There's a documented replacement for using `imp.new_module` which would make a lovely patch: https://docs.python.org/3.9/library/imp.html#imp.new_module
