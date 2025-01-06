From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.runstats: init at 2.0.0
Date: Mon, 06 Jan 2025 13:54:24 +0000
Message-ID: <371277.rc1904179972@nixpkgs.nixlore.dev>
In-Reply-To: <371277.rc1904165707@nixpkgs.nixlore.dev>
References: <371277@nixpkgs.nixlore.dev> <371277.rc1904165707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371277#discussion_r1904179972
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/runstats/default.nix b/pkgs/development/python-modules/runstats/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "runstats" ];
> +
> +  meta = {
> +    description = "Python module for computing statistics and regression in a single pass.";
> +    homepage = "https://github.com/grantjenks/python-runstats";
> +    changelog = "https://github.com/grantjenks/python-runstats/blob/${src.rev}/CHANGELOG";

Sorry i just deleted it and now i am looking but there isn't even a CHANGELOG file in the repo. I must have confused it with some other package from my derivations.
