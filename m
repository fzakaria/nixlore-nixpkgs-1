From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.osc-diagram: init at unstable-2023-08-07
Date: Sat, 24 Feb 2024 15:34:49 +0000
Message-ID: <291089.rc1501591306@nixpkgs.nixlore.dev>
In-Reply-To: <291089.rc1501590155@nixpkgs.nixlore.dev>
References: <291089@nixpkgs.nixlore.dev> <291089.rc1501590155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291089#discussion_r1501591306
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osc-diagram/default.nix b/pkgs/development/python-modules/osc-diagram/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "osc_diagram" ];
> +
> +  meta = with lib; {
> +    description = "Build Outscale cloud diagrams";
> +    homepage = "https://github.com/outscale-mgo/osc-diagram";
> +    maintainers = with maintainers; [ nicolas-goudry ];

There isn't any license declared in the source repository.

I looked at nixpkgs available licenses and didn't find `noLicense` or something similar which would indicate that there is no license.
