From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nixpkgs-updaters-library: init at 1.0.2
Date: Fri, 24 Jan 2025 13:30:01 +0000
Message-ID: <376386.rc1928680675@nixpkgs.nixlore.dev>
In-Reply-To: <376386@nixpkgs.nixlore.dev>
References: <376386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376386#discussion_r1928680675
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbdb/default.nix b/pkgs/development/python-modules/nbdb/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    # flaky
> +    "test_write_in_background"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Simple key-value database for my small projects";

![image](https://github.com/user-attachments/assets/54223dfc-804e-4615-a600-4b59d03020e8)

Never gets old
