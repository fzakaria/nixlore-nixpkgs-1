From: "javaes" <javaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frr-exporter: init at 1.2.0
Date: Wed, 08 May 2024 23:51:24 +0000
Message-ID: <309442.rc1594815621@nixpkgs.nixlore.dev>
In-Reply-To: <309442.rc1593857706@nixpkgs.nixlore.dev>
References: <309442@nixpkgs.nixlore.dev> <309442.rc1593857706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309442#discussion_r1594815621
X-GitHub-Login: javaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26506,6 +26506,7 @@ with pkgs;
>    prometheus-fastly-exporter = callPackage ../servers/monitoring/prometheus/fastly-exporter.nix { };
>    prometheus-flow-exporter = callPackage ../servers/monitoring/prometheus/flow-exporter.nix { };
>    prometheus-fritzbox-exporter = callPackage ../servers/monitoring/prometheus/fritzbox-exporter.nix { };
> +  prometheus-frr-exporter = callPackage ../by-name/fr/frr-exporter/package.nix { };

What about the apparent convention (couldn't find it documented) that all exporters for prometheus should start with `prometheus-[..]`? Should I rename the package and put it into the `by-name` path instead of the remapping here?
