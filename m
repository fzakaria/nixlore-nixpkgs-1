From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bounty: init at 0.1.0-unstable-25-01-29
Date: Fri, 14 Feb 2025 18:25:43 +0000
Message-ID: <377842.rc1956564048@nixpkgs.nixlore.dev>
In-Reply-To: <377842.patch.a1d450e27848@nixpkgs.nixlore.dev>
References: <377842@nixpkgs.nixlore.dev> <377842.patch.a1d450e27848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377842#discussion_r1956564048
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bounty/package.nix b/pkgs/by-name/bo/bounty/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    libgit2
> +  ];
> +
> +  meta = {
> +    description = "A CLI tool for ghbountybot";
> +    homepage = "https://github.com/ghbountybot/cli";
> +    license = [ lib.licenses.mit ];
> +    maintainers = with maintainers; [ andrewgazelka ];

This is missing lib and is causing eval to fail
