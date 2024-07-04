From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: build from source
Date: Thu, 04 Jul 2024 13:14:51 +0000
Message-ID: <324541.rc1665698930@nixpkgs.nixlore.dev>
In-Reply-To: <324541.patch.13f7c7ef76b5@nixpkgs.nixlore.dev>
References: <324541@nixpkgs.nixlore.dev> <324541.patch.13f7c7ef76b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324541#discussion_r1665698930
X-GitHub-Login: Guanran928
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

Does this work under NixOS?
