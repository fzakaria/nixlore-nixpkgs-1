From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-deluge-exporter: init at 2.4.0-unstable-2024-06-02
Date: Sat, 08 Jun 2024 23:42:13 +0000
Message-ID: <317107.rc1632133057@nixpkgs.nixlore.dev>
In-Reply-To: <317107.rc1632120500@nixpkgs.nixlore.dev>
References: <317107@nixpkgs.nixlore.dev> <317107.rc1632120500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317107#discussion_r1632133057
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26344,6 +26344,7 @@ with pkgs;
>    prometheus-collectd-exporter = callPackage ../servers/monitoring/prometheus/collectd-exporter.nix { };
>    prometheus-consul-exporter = callPackage ../servers/monitoring/prometheus/consul-exporter.nix { };
>    prometheus-dcgm-exporter = callPackage ../servers/monitoring/prometheus/dcgm-exporter { };
> +  prometheus-deluge-exporter = callPackage ../servers/monitoring/prometheus/deluge-exporter.nix { };

Sure that works. I did that for other packages. I wasn’t sure if here was one of those exceptions or not since so many exporters are here too.
