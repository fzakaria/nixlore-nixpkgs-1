From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dohq-artifactory: init at 0.10.0
Date: Sun, 07 Jul 2024 13:17:18 +0000
Message-ID: <323846.rc1667692485@nixpkgs.nixlore.dev>
In-Reply-To: <323846.rc1667690185@nixpkgs.nixlore.dev>
References: <323846@nixpkgs.nixlore.dev> <323846.rc1667690185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323846#discussion_r1667692485
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dohq-artifactory/default.nix b/pkgs/development/python-modules/dohq-artifactory/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    requests
> +    python-dateutil
> +    pyjwt
> +  ];
> +
> +  pythonImportsCheck = [ "artifactory" ];
> +
> +  pytestFlagsArray = [ "tests/unit" ];

Seems like their tests are not published in the pypi package. Would it be better to fetch from GitHub, if only to run the tests?
