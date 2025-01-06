From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.runstats: init at 2.0.0
Date: Mon, 06 Jan 2025 13:43:52 +0000
Message-ID: <371277.rc1904168182@nixpkgs.nixlore.dev>
In-Reply-To: <371277.rc1904165707@nixpkgs.nixlore.dev>
References: <371277@nixpkgs.nixlore.dev> <371277.rc1904165707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371277#discussion_r1904168182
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

no sorry. i dont know how it got there. i will delete it immediately.
