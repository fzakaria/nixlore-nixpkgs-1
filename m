From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bucketloot: init at 2.0
Date: Fri, 14 Feb 2025 03:13:38 +0000
Message-ID: <381907.rc1955499738@nixpkgs.nixlore.dev>
In-Reply-To: <381907.patch.ce6ab0d7e104@nixpkgs.nixlore.dev>
References: <381907@nixpkgs.nixlore.dev> <381907.patch.ce6ab0d7e104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381907#discussion_r1955499738
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bucketloot/package.nix b/pkgs/by-name/bu/bucketloot/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-4lAi6Rz3d98NT4Omqjbs8xnrmCCzY24oVddUneegN0A=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];

Nothing to change here, but I am asking out of curiosity, that do these flags do? I'm new to the Go side of things
