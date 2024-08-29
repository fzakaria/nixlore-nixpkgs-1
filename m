From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spoofdpi: init at 0.10.12
Date: Thu, 29 Aug 2024 17:58:02 +0000
Message-ID: <337795.rc1736838308@nixpkgs.nixlore.dev>
In-Reply-To: <337795.rc1736570484@nixpkgs.nixlore.dev>
References: <337795@nixpkgs.nixlore.dev> <337795.rc1736570484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337795#discussion_r1736838308
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spoofdpi/package.nix b/pkgs/by-name/sp/spoofdpi/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  vendorHash = "sha256-47Gt5SI6VXq4+1T0LxFvQoYNk+JqTt3DonDXLfmFBzw=";
> +
> +  meta = {
> +    homepage = "https://github.com/xvzc/SpoofDPI";
> +    description = "A simple and fast anti-censorship tool written in Go";
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.all;

> It's actually this
> 
> https://github.com/NixOS/nixpkgs/blob/91b1ab3465a334c2de084e6945238e88c2d1a302/pkgs/build-support/go/module.nix#L314

oh, ok!
