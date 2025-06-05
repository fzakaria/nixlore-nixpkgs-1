From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wstunnel: 10.3.0 -> 10.4.2
Date: Thu, 05 Jun 2025 07:36:51 +0000
Message-ID: <414091.rc2128162392@nixpkgs.nixlore.dev>
In-Reply-To: <414091.rc2127809184@nixpkgs.nixlore.dev>
References: <414091@nixpkgs.nixlore.dev> <414091.rc2127809184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414091#discussion_r2128162392
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -394,6 +400,7 @@ let
>                  socket-so-mark = soMark;
>                  http-upgrade-path-prefix = upgradePathPrefix;
>                  tls-sni-override = tlsSNI;
> +                tls-ech-enable = tlsEch;

Sure, but in another PR, let's not block this update on that.
