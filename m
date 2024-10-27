From: "benjaminedwardwebb" <benjaminedwardwebb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: refactor to add variant with enabled plugins
Date: Sun, 27 Oct 2024 22:29:53 +0000
Message-ID: <333837.rc1818196185@nixpkgs.nixlore.dev>
In-Reply-To: <333837.rc1818186934@nixpkgs.nixlore.dev>
References: <333837@nixpkgs.nixlore.dev> <333837.rc1818186934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333837#discussion_r1818196185
X-GitHub-Login: benjaminedwardwebb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmenu-rs/package.nix b/pkgs/by-name/dm/dmenu-rs/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  pkg-config,
> +  python3,
> +  rustPlatform,
> +  stdenv,
> +  xclip,
> +  xdg-utils,
> +  enablePlugins ? false,
> +}:

I'll do that. I checked another package quickly to try to determine if you had separated the arguments only for the benefit of my understanding here in this GitHub comment, or if your intention was that the vertical whitespace separation and `#` comments were to be actually in the code. The package I happened to look at briefly as an example didn't have the vertical whitespace or `#` comments for each section, so I didn't add them.
