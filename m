From: "AveryanAlex" <AveryanAlex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byedpi: init at 0.13.1
Date: Wed, 21 Aug 2024 18:41:54 +0000
Message-ID: <336363.rc1725549531@nixpkgs.nixlore.dev>
In-Reply-To: <336363.rc1725532948@nixpkgs.nixlore.dev>
References: <336363@nixpkgs.nixlore.dev> <336363.rc1725532948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336363#discussion_r1725549531
X-GitHub-Login: AveryanAlex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/byedpi/package.nix b/pkgs/by-name/by/byedpi/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  strictDeps = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "SOCKS proxy server implementing some of DPI bypass methods";

Thanks! But maybe completely rewrite description? Like "SOCKS5 proxy server that bypasses dpi-based censorship"?
