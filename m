From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_rundir: init at 1.0.0
Date: Mon, 17 Mar 2025 20:20:17 +0000
Message-ID: <390489.rc1999550399@nixpkgs.nixlore.dev>
In-Reply-To: <390489.rc1997747191@nixpkgs.nixlore.dev>
References: <390489@nixpkgs.nixlore.dev> <390489.rc1997747191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390489#discussion_r1999550399
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pam_rundir/package.nix b/pkgs/by-name/pa/pam_rundir/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    "--securedir=/lib/security"
> +    "--with-parentdir=/run/user"
> +  ];
> +
> +  installFlags = [
> +    "DESTDIR=$(out)"
> +  ];
> +

anyways, it occurs to me that these scripts won't even work given this is a random download
