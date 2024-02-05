From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lx-music-desktop: init at 2.6.0
Date: Mon, 05 Feb 2024 08:42:32 +0000
Message-ID: <286446.rc1477833042@nixpkgs.nixlore.dev>
In-Reply-To: <286446.patch.59e1cf86b47b@nixpkgs.nixlore.dev>
References: <286446@nixpkgs.nixlore.dev> <286446.patch.59e1cf86b47b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286446#discussion_r1477833042
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lx-music-desktop/default.nix b/pkgs/applications/audio/lx-music-desktop/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +, xorg
> +}:
> +
> +let
> +  pname = "lx-music-desktop";
> +  version = "2.6.0";
> +
> +  buildUrl = version: arch: "https://github.com/lyswhut/lx-music-desktop/releases/download/v${version}/lx-music-desktop_${version}_${arch}.deb";

version can be removed from argument, version from let block can be used instead
