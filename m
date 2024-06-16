From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerjoular: init at 0.7.3
Date: Sun, 16 Jun 2024 18:49:45 +0000
Message-ID: <320289.rc1641951733@nixpkgs.nixlore.dev>
In-Reply-To: <320289.patch.c64175dae051@nixpkgs.nixlore.dev>
References: <320289@nixpkgs.nixlore.dev> <320289.patch.c64175dae051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320289#discussion_r1641951733
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/powerjoular/package.nix b/pkgs/by-name/po/powerjoular/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "CLI software to monitor the power consumption of software and hardware components";
> +    homepage = "https://github.com/joular/powerjoular";
> +    maintainers = [ maintainers.julienmalka ];
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.all;

Please restrict this to Linux only.

According to their docs: `In all platforms, PowerJoular works currently only on GNU/Linux.`.
