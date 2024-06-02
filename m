From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xfce.xfmpc: init at 0.3.1-2024-05-29
Date: Sun, 02 Jun 2024 06:37:35 +0000
Message-ID: <316510.rc1623337919@nixpkgs.nixlore.dev>
In-Reply-To: <316510.rc1623305199@nixpkgs.nixlore.dev>
References: <316510@nixpkgs.nixlore.dev> <316510.rc1623305199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316510#discussion_r1623337919
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xf/xfmpc/package.nix b/pkgs/by-name/xf/xfmpc/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    # makefiles, the build fails with a wierd and hard to understand error.
> +    "--enable-maintainer-mode"
> +  ];
> +
> +  meta = with lib; {
> +    description = "MPD client written in GTK";
> +    homepage = "https://gitlab.xfce.org/apps/xfmpc";
> +    changelog = "https://gitlab.xfce.org/apps/xfmpc/-/blob/${src.rev}/NEWS";

> You gotta use `finalAttrs.src`. It doesn't build otherwise.

Thanks!
