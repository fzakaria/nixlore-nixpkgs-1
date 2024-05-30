From: "amyipdev" <amyipdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itools: init at 1.1
Date: Thu, 30 May 2024 15:55:05 +0000
Message-ID: <315797.rc1621003798@nixpkgs.nixlore.dev>
In-Reply-To: <315797.rc1620064360@nixpkgs.nixlore.dev>
References: <315797@nixpkgs.nixlore.dev> <315797.rc1620064360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315797#discussion_r1621003798
X-GitHub-Login: amyipdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/it/itools/package.nix b/pkgs/by-name/it/itools/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    hash = "sha256-DxTZaq2SlEmy9k7iAdjctpPkk+2rIaF+xEcfXj/ERWw=";
> +  };
> +
> +  preConfigure = ''
> +    autoreconf -f -i
> +  '';
> +
> +  meta = with lib; {

These things need to be better documented up front in the docs, not just buried in issues that no one new will ever see...
