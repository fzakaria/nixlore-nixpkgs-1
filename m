From: "blacksd" <blacksd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wezterm: fix darwin build, produce a valid macOS Application bundle
Date: Tue, 24 Jun 2025 04:50:55 +0000
Message-ID: <419449.rc2162954454@nixpkgs.nixlore.dev>
In-Reply-To: <419449.rc2162950942@nixpkgs.nixlore.dev>
References: <419449@nixpkgs.nixlore.dev> <419449.rc2162950942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419449#discussion_r2162954454
X-GitHub-Login: blacksd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
> @@ -26,7 +26,6 @@
>    xcbutilwm,
>    zlib,
>  }:
> -

added it back in bf339f3
