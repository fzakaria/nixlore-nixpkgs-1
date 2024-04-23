From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] githooks: init at 3.0.1
Date: Tue, 23 Apr 2024 12:53:17 +0000
Message-ID: <306125.rc1576204071@nixpkgs.nixlore.dev>
In-Reply-To: <306125.rc1576114978@nixpkgs.nixlore.dev>
References: <306125@nixpkgs.nixlore.dev> <306125.rc1576114978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306125#discussion_r1576204071
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/githooks/package.nix b/pkgs/by-name/gi/githooks/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    "-w" # Disable DWARF generation.
> +  ];
> +
> +  tags = ["package_manager_enabled"];
> +
> +  doCheck = false;
> +
> +  postConfigure = ''

Yes we need to configure some build files before building.
