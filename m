From: "HU90m" <HU90m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fusesoc: Updated to 2.4.3
Date: Mon, 05 Jan 2026 11:52:41 +0000
Message-ID: <419605.rc2661243697@nixpkgs.nixlore.dev>
In-Reply-To: <419605.rc2375373994@nixpkgs.nixlore.dev>
References: <419605@nixpkgs.nixlore.dev> <419605.rc2375373994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419605#discussion_r2661243697
X-GitHub-Login: HU90m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/fusesoc/default.nix b/pkgs/tools/package-management/fusesoc/default.nix
> @@ -31,20 +32,11 @@ buildPythonPackage rec {
> [...]
> -    "--suffix PATH : ${
> -      lib.makeBinPath [
> -        iverilog
> -        verilator
> -        gnumake
> -      ]
> -    }"
> -  ];

I thought FuseSoC users may not want verilator, iverilog or gnumake (or not the nixpkgs version of them). It's an unnecessary dependency.
