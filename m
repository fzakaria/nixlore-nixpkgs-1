From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/miniflux: vendor & use upstream systemd service
Date: Sat, 19 Oct 2024 19:53:07 +0000
Message-ID: <325037.rc1807467624@nixpkgs.nixlore.dev>
In-Reply-To: <325037.rc1807456583@nixpkgs.nixlore.dev>
References: <325037@nixpkgs.nixlore.dev> <325037.rc1807456583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325037#discussion_r1807467624
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miniflux/package.nix b/pkgs/by-name/mi/miniflux/package.nix
> @@ -24,6 +24,10 @@ buildGoModule rec {
>    postInstall = ''
>      mv $out/bin/miniflux.app $out/bin/miniflux
>      installManPage miniflux.1
> +
> +    # Upstream vendors a Systemd service.

How is it the wrong term?
