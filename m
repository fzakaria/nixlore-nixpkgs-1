From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wezterm: fix darwin build, produce a valid macOS Application bundle
Date: Tue, 24 Jun 2025 04:47:03 +0000
Message-ID: <419449.rc2162950942@nixpkgs.nixlore.dev>
In-Reply-To: <419449.patch.c50af17f7852@nixpkgs.nixlore.dev>
References: <419449@nixpkgs.nixlore.dev> <419449.patch.c50af17f7852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419449#discussion_r2162950942
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
> @@ -26,7 +26,6 @@
>    xcbutilwm,
>    zlib,
>  }:
> -

Add this line back.  It's not relevant to the issue.
