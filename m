From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] wazuh-agent: init at 4.7.3
Date: Mon, 13 May 2024 01:53:32 +0000
Message-ID: <309573.rc1597788514@nixpkgs.nixlore.dev>
In-Reply-To: <309573.patch.cc90d5e2ef03@nixpkgs.nixlore.dev>
References: <309573@nixpkgs.nixlore.dev> <309573.patch.cc90d5e2ef03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309573#discussion_r1597788514
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wazuh/package.nix b/pkgs/by-name/wa/wazuh/package.nix
> @@ -0,0 +1,249 @@
> [...]
> +    rm -rf $out/src # Remove src
> +  '';
> +
> +  meta = with lib; {
> +    description = "Wazuh agent for NixOS";
> +    homepage = "https://wazuh.com";
> +    maintainers = with maintainers; [ V3ntus sjdwhiting ];
> +  };

1. Please add `license` and `platforms`.
2. Do not use `with lib;`. See #208242.
