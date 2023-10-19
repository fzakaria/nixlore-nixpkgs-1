From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Rainbowcrack: init at 1.8
Date: Thu, 19 Oct 2023 20:46:07 +0000
Message-ID: <261760.rc1366093021@nixpkgs.nixlore.dev>
In-Reply-To: <261760.r1688607399@nixpkgs.nixlore.dev>
References: <261760@nixpkgs.nixlore.dev> <261760.r1688607399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261760#discussion_r1366093021
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firewalk/package.nix b/pkgs/by-name/fi/firewalk/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "firewalk";
> +  version = "5.0";
> +
> +  src = fetchurl {
> +    url = "http://web.archive.org/web/20060925223218/http://www.packetfactory.net/firewalk/dist/firewalk-5.0.tgz";

Have you verified that this builds? Page says 2003, if this works it's a miracle
