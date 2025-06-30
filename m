From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linkding: init at 1.36.0
Date: Mon, 30 Jun 2025 17:17:04 +0000
Message-ID: <404962.rc2175551843@nixpkgs.nixlore.dev>
In-Reply-To: <404962.patch.e3d17c100454@nixpkgs.nixlore.dev>
References: <404962@nixpkgs.nixlore.dev> <404962.patch.e3d17c100454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404962#discussion_r2175551843
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linkding/package.nix b/pkgs/by-name/li/linkding/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    python3Packages.six
> +    python3Packages.soupsieve
> +    python3Packages.sqlparse
> +    python3Packages.supervisor
> +    python3Packages.urllib3
> +    python3Packages.waybackpy
> +    python3Packages.webencodings
> +    uwsgi

Is `uwsgi` really needed in the *package* dependencies? This doesn't seem to be the case anywhere else in `/pkgs/` either.
