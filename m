From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dvb-apps: init at 1.1.1-unstable-2014-03-21
Date: Tue, 07 Nov 2023 17:52:15 +0000
Message-ID: <266108.rc1385320830@nixpkgs.nixlore.dev>
In-Reply-To: <266108@nixpkgs.nixlore.dev>
References: <266108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266108#discussion_r1385320830
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/dvb-apps/default.nix b/pkgs/applications/video/dvb-apps/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  installPhase = "make prefix=$out install";
> +
> +  meta = {
> +    description = "Linux DVB API applications and utilities";
> +    homepage = "https://linuxtv.org/";
> +    platforms = lib.platforms.linux;
> +    license = lib.licenses.gpl2;

`gpl2Only` or `gpl2Plus`?
