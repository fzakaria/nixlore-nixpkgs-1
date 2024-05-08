From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frr-exporter: init at 1.2.0
Date: Wed, 08 May 2024 11:13:00 +0000
Message-ID: <309442.rc1593857706@nixpkgs.nixlore.dev>
In-Reply-To: <309442.r2045363183@nixpkgs.nixlore.dev>
References: <309442@nixpkgs.nixlore.dev> <309442.r2045363183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309442#discussion_r1593857706
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26506,6 +26506,7 @@ with pkgs;
>    prometheus-fastly-exporter = callPackage ../servers/monitoring/prometheus/fastly-exporter.nix { };
>    prometheus-flow-exporter = callPackage ../servers/monitoring/prometheus/flow-exporter.nix { };
>    prometheus-fritzbox-exporter = callPackage ../servers/monitoring/prometheus/fritzbox-exporter.nix { };
> +  prometheus-frr-exporter = callPackage ../by-name/fr/frr-exporter/package.nix { };

It can be built without adding prometheus-frr-exporter to pkgs/top-level/all-packages.nix because you have set the derivation file in pkgs/byname.

ref: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md
