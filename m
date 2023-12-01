From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snowmachine: 1.0.1 -> 2.0.1
Date: Fri, 01 Dec 2023 03:03:00 +0000
Message-ID: <271347.rc1411547213@nixpkgs.nixlore.dev>
In-Reply-To: <271347.patch.25096a982657@nixpkgs.nixlore.dev>
References: <271347@nixpkgs.nixlore.dev> <271347.patch.25096a982657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271347#discussion_r1411547213
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/snowmachine/default.nix b/pkgs/applications/misc/snowmachine/default.nix
> @@ -19,6 +19,6 @@ buildPythonPackage rec {
>      description = "A python script that will make your terminal snow";
>      homepage = "https://github.com/sontek/snowmachine";
>      license = with licenses; [ bsd3 ];
> -    maintainers = with maintainers; [ djanatyn ];
> +    maintainers = with maintainers; [ sontek ];

Have you added yourself to maintainers list?
