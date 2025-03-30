From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] littlenavmap: init 3.0.16
Date: Sun, 30 Mar 2025 13:29:20 +0000
Message-ID: <394303.rc2020157849@nixpkgs.nixlore.dev>
In-Reply-To: <394303.rc2020067743@nixpkgs.nixlore.dev>
References: <394303@nixpkgs.nixlore.dev> <394303.rc2020067743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394303#discussion_r2020157849
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/littlenavmap/atools.nix b/pkgs/by-name/li/littlenavmap/atools.nix
> @@ -0,0 +1,46 @@
> [...]
> +    rmdir $out
> +    mv D/atools $out
> +  '';
> +
> +  dontWrapQtApps = true;
> +
> +  meta = {
> +    description = "Atools is a static library extending Qt for exception handling, a log4j like logging framework, Flight Simulator related utilities like BGL reader and more";

Thanks, I updated the PR
