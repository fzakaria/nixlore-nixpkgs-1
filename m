From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.rospkg: init at 1.6.0
Date: Tue, 29 Apr 2025 07:06:56 +0000
Message-ID: <401730.rc2065662530@nixpkgs.nixlore.dev>
In-Reply-To: <401730.rc2064176699@nixpkgs.nixlore.dev>
References: <401730@nixpkgs.nixlore.dev> <401730.rc2064176699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401730#discussion_r2065662530
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rospkg/default.nix b/pkgs/development/python-modules/rospkg/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  doCheck = true;
> +
> +  pythonImportCheck = [ "rospkg" ];
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = pname;

done
