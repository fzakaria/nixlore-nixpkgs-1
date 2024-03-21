From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aprx: init at 2.9.1-unstable-2021-09-21
Date: Thu, 21 Mar 2024 06:44:24 +0000
Message-ID: <293890.rc1533318063@nixpkgs.nixlore.dev>
In-Reply-To: <293890.rc1518815620@nixpkgs.nixlore.dev>
References: <293890@nixpkgs.nixlore.dev> <293890.rc1518815620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293890#discussion_r1533318063
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/aprx/package.nix b/pkgs/by-name/ap/aprx/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  buildInputs = [ perl ];
> +
> +  CFLAGS = "-fcommon -O2";
> +
> +  configureFlags = [ "--with-erlangstorage" ];
> +
> +  installPhase = ''

This works and was incorporated into the most recent fixup
