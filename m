From: "kanielrkirby" <kanielrkirby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazysql: init at 0.1.8
Date: Sun, 16 Jun 2024 12:34:26 +0000
Message-ID: <303238.rc1641834877@nixpkgs.nixlore.dev>
In-Reply-To: <303238.rc1641511890@nixpkgs.nixlore.dev>
References: <303238@nixpkgs.nixlore.dev> <303238.rc1641511890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303238#discussion_r1641834877
X-GitHub-Login: kanielrkirby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazysql/package.nix b/pkgs/by-name/la/lazysql/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-yPf9/SM4uET/I8FsDU1le9JgxELu0DR9k7mv8PnBwvQ=";
> +  };
> +
> +  vendorHash = "sha256-tgD6qoCVC1ox15VPJWVvhe4yg3R81ktMuW2dsaU69rY=";
> +
> +  buildInputs = [
> +    xorg.libX11

Interesting, I'll be sure to let you know if I notice it being done. Really appreciate your time!
