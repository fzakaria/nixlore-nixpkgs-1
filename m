From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 1.7.5 -> 1.7.7; clash-verge-rev: build from source; clash-verge-rev: add bot-wxt1221 as maintainers;
Date: Fri, 23 Aug 2024 11:53:27 +0000
Message-ID: <335998.rc1728850384@nixpkgs.nixlore.dev>
In-Reply-To: <335998.patch.766b1bc091de@nixpkgs.nixlore.dev>
References: <335998@nixpkgs.nixlore.dev> <335998.patch.766b1bc091de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335998#discussion_r1728850384
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
> @@ -1,66 +1,133 @@
> [...]
> +
> +    mkdir -p $out/{bin,share,lib/clash-verge/resources}
> +
> +    cp -r ${unwrapped}/share/* $out/share
> +    ln -s ${service}/bin/clash-verge-service $out/bin/clash-verge-service
> +    cp -r ${unwrapped}/bin/clash-verge $out/bin/clash-verge
> +    ln -s ${mihomo}/bin/mihomo $out/bin/verge-mihomo
> +    ln -s ${mihomo}/bin/mihomo $out/bin/verge-mihomo-alpha

This is still confusing. The user sees that there is a mihomo-alpha core while it's not alpha.
