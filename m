From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scx: 1.0.5 -> 1.0.6; build all rust subpackages together
Date: Fri, 22 Nov 2024 15:03:04 +0000
Message-ID: <358154.rc1854051703@nixpkgs.nixlore.dev>
In-Reply-To: <358154.rc1854028339@nixpkgs.nixlore.dev>
References: <358154@nixpkgs.nixlore.dev> <358154.rc1854028339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358154#discussion_r1854051703
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/scx/default.nix b/pkgs/os-specific/linux/scx/default.nix
> @@ -1,79 +1,36 @@
> [...]
> +      rev = "refs/tags/v${versionInfo.scx.version}";
> +      inherit (versionInfo.scx) hash;
> +    };
> +
> +    meta = {
> +      homepage = "https://github.com/sched-ext/scx";
> +      license = lib.licenses.gpl2Only;
> +      platforms = lib.platforms.linux;

Done, thanks
