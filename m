From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.temporalio: init at 1.11.0
Date: Wed, 13 Nov 2024 23:50:33 +0000
Message-ID: <353720.rc1841334575@nixpkgs.nixlore.dev>
In-Reply-To: <353720.rc1839082847@nixpkgs.nixlore.dev>
References: <353720@nixpkgs.nixlore.dev> <353720.rc1839082847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353720#discussion_r1841334575
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/temporalio/default.nix b/pkgs/development/python-modules/temporalio/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  propagatedBuildInputs = [ typing-extensions ];
> +
> +  pythonImportsCheck = [
> +    "temporalio"
> +    "temporalio.client"
> +    "temporalio.worker"
> +  ];
> +

This requires some work with the deprecated `temporalite` - I plan to create integration tests for Temporal later.
