From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xfce.xfmpc: init at 0.3.1-2024-05-29
Date: Wed, 05 Jun 2024 11:33:00 +0000
Message-ID: <316510.rc1627579489@nixpkgs.nixlore.dev>
In-Reply-To: <316510.rc1627465006@nixpkgs.nixlore.dev>
References: <316510@nixpkgs.nixlore.dev> <316510.rc1627465006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316510#discussion_r1627579489
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/applications/xfmpc/default.nix b/pkgs/desktops/xfce/applications/xfmpc/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    libxfce4ui
> +    libmpd
> +  ];
> +  configureFlags = [
> +    # From some reason, upstream conditioned this maintainer mode with the
> +    # search of the vala compiler in `configure.ac`. Without `VALAC` set in the
> +    # makefiles, the build fails with a wierd and hard to understand error.
> +    "--enable-maintainer-mode"

> It looks like devs [don't quite understand](https://matrix.to/#/!lhGQfSoqXljRjKiRMt:matrix.org/$7cHH2oMaUcMnkNYZ8Zc5cH8gwyR2_0OWxDQxBsysjTM?via=matrix.org&via=tarricone.org&via=tchncs.de) why we are not using release tarballs 🙃

Couldn't open that link.. But I understand it's not super important to understand it.
