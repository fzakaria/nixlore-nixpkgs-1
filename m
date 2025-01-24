From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python313Packages.sigstore: 3.5.3 -> 3.6.1
Date: Fri, 24 Jan 2025 04:59:10 +0000
Message-ID: <374983.rc1928089529@nixpkgs.nixlore.dev>
In-Reply-To: <374983.rc1925705308@nixpkgs.nixlore.dev>
References: <374983@nixpkgs.nixlore.dev> <374983.rc1925705308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374983#discussion_r1928089529
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rfc3161-client/default.nix b/pkgs/development/python-modules/rfc3161-client/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  src = fetchPypi {
> +    pname = "rfc3161_client";
> +    inherit version;
> +    hash = "sha256-YmYZ0SFUx5PANPxy/bBQQ7actMonjNsLiJGU6Hr3Fys=";
> +  };
> +
> +  pyproject = true;

Only because pypi is more easier to write.
