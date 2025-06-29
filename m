From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins.wl-clipboard: init at 0-unstable-2025-05-22
Date: Sun, 29 Jun 2025 02:35:41 +0000
Message-ID: <410211.rc2173577410@nixpkgs.nixlore.dev>
In-Reply-To: <410211.rc2173561289@nixpkgs.nixlore.dev>
References: <410211@nixpkgs.nixlore.dev> <410211.rc2173561289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410211#discussion_r2173577410
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/wl-clipboard/default.nix b/pkgs/by-name/ya/yazi/plugins/wl-clipboard/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  fetchFromGitHub,
> +  mkYaziPlugin,
> +}:
> +mkYaziPlugin {
> +  pname = "wl-clipboard.yazi";
> +  version = "0-unstable-2025-05-22";
> +
> +  installPhase = ''

Little weird, but I wouldn't block a PR on this only, especially when I'm pretty sure it's an [undocumented standard](https://github.com/NixOS/nixpkgs/issues/387072).
