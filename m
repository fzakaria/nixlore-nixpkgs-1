From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rimsort: init at 1.0.30
Date: Fri, 27 Jun 2025 15:25:02 +0000
Message-ID: <418507.rc2172282230@nixpkgs.nixlore.dev>
In-Reply-To: <418507.patch.ff90ff193ef0@nixpkgs.nixlore.dev>
References: <418507@nixpkgs.nixlore.dev> <418507.patch.ff90ff193ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418507#discussion_r2172282230
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rimsort/package.nix b/pkgs/by-name/ri/rimsort/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +
> +  steam,
> +}:
> +let
> +  pname = "rimsort";
> +  version = "1.0.20";
> +
> +  srcs = [

If we only ever use one or the other and never srcs completely, we should split it up and put them onto two variables to not mistake it for the really srcs used to unpack multiple sources
