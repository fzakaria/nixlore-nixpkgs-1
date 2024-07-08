From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: build from source
Date: Mon, 08 Jul 2024 03:02:23 +0000
Message-ID: <324541.rc1667887676@nixpkgs.nixlore.dev>
In-Reply-To: <324541.rc1665698930@nixpkgs.nixlore.dev>
References: <324541@nixpkgs.nixlore.dev> <324541.rc1665698930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324541#discussion_r1667887676
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
> @@ -1,19 +1,229 @@
> [...]
> +    ln -s ${unset_dns} resources/unset_dns.sh
> +    ln -s ${country} resources/Country.mmdb
> +    ln -s ${v2ray-domain-list-community}/share/v2ray/geosite.dat resources/geosite.dat
> +    ln -s ${v2ray-geoip}/share/v2ray/geoip.dat resources/geoip.dat
> +
> +    ln -s ${service_components}/bin/clash-verge-service resources/clash-verge-service
> +    ln -s ${service_components}/bin/install-service resources/install-service
> +    ln -s ${service_components}/bin/uninstall-service resources/uninstall-service

> Does this work under NixOS?

Not tested yet but I guess nope.
