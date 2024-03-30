From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcu: init at 2024.001n
Date: Sat, 30 Mar 2024 12:22:15 +0000
Message-ID: <287775.rc1545327073@nixpkgs.nixlore.dev>
In-Reply-To: <287775.rc1541844691@nixpkgs.nixlore.dev>
References: <287775@nixpkgs.nixlore.dev> <287775.rc1541844691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287775#discussion_r1545327073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rcu/package.nix b/pkgs/by-name/rc/rcu/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +, system-config-printer
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "rcu";
> +  version = "2024.001m";
> +
> +  format = "other";

Urgh...
