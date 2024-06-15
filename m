From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazysql: init at 0.1.8
Date: Sat, 15 Jun 2024 15:42:46 +0000
Message-ID: <303238.rc1641255000@nixpkgs.nixlore.dev>
In-Reply-To: <303238.patch.abe27b541cbc@nixpkgs.nixlore.dev>
References: <303238@nixpkgs.nixlore.dev> <303238.patch.abe27b541cbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303238#discussion_r1641255000
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazysql/package.nix b/pkgs/by-name/la/lazysql/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  vendorHash = "sha256-tgD6qoCVC1ox15VPJWVvhe4yg3R81ktMuW2dsaU69rY=";
> +
> +  buildInputs = [
> +    xorg.libX11
> +  ];
> +
> +  meta = with lib; {
> +    description = "A cross-platform TUI database management tool written in Go.";

```suggestion
    description = "A cross-platform TUI database management tool written in Go";
```
