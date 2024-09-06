From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dmarc-metrics-exporter: disable flaky tests
Date: Fri, 06 Sep 2024 20:03:34 +0000
Message-ID: <340031.rc1747655988@nixpkgs.nixlore.dev>
In-Reply-To: <340031.rc1747647723@nixpkgs.nixlore.dev>
References: <340031@nixpkgs.nixlore.dev> <340031.rc1747647723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340031#discussion_r1747655988
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/dmarc-metrics-exporter/default.nix b/pkgs/servers/monitoring/prometheus/dmarc-metrics-exporter/default.nix
> @@ -41,6 +43,12 @@ python3.pkgs.buildPythonApplication rec {
>      requests
>    ];
>  
> +  disabledTests = lib.optionals stdenv.isDarwin [

Done !
