From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_python3Packages.ixia:_1.3.2_=E2=86=92_2.0.0,_od?= =?utf-8?q?dsprout:_0.1.1_=E2=86=92_0.1.2?=
Date: Mon, 27 Jan 2025 07:15:11 +0000
Message-ID: <377152.rc1930067017@nixpkgs.nixlore.dev>
In-Reply-To: <377152.patch.b50e89f410ae@nixpkgs.nixlore.dev>
References: <377152@nixpkgs.nixlore.dev> <377152.patch.b50e89f410ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377152#discussion_r1930067017
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oddsprout/default.nix b/pkgs/development/python-modules/oddsprout/default.nix
> @@ -21,25 +20,16 @@ buildPythonPackage rec {
> [...]
>      repo = "oddsprout";
>      tag = "v${version}";
> -    hash = "sha256-BOUYq4yny3ScgzCzx2cpeK4e7nxxwTj8mJ42nr59mFA=";
> +    hash = "sha256-RfAU3/Je3aC8JjQ51DqRCSAIfW2tQmQPP6G0/bfa1ZE=";
>    };
>  
> -  build-system = [ poetry-core ];
> +  build-system = [ hatchling ];

I'm just curious, why this change?
