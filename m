From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_rundir: init at 1.0.0
Date: Sun, 16 Mar 2025 22:24:26 +0000
Message-ID: <390489.rc1997750269@nixpkgs.nixlore.dev>
In-Reply-To: <390489.rc1997747191@nixpkgs.nixlore.dev>
References: <390489@nixpkgs.nixlore.dev> <390489.rc1997747191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390489#discussion_r1997750269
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

is that actually needed? i thought the scripts/bots did a decent job of taking care of this without the attribute?
