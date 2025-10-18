From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Sat, 18 Oct 2025 07:24:26 +0000
Message-ID: <424464.rc2441735820@nixpkgs.nixlore.dev>
In-Reply-To: <424464@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#discussion_r2441735820
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/plugins/main-repo-plugin-builder.nix b/pkgs/by-name/na/navidrome/plugins/main-repo-plugin-builder.nix
> @@ -0,0 +1,27 @@
> [...]
> +  buildGo124Module,
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  navidrome,
> +}:
> +
> +# Builds plugins from the navidrome example folder

`example-builder` is a bad name, and this comment does a lot of heavy lifting to make up for it. My instant assumption is that this file itself would be an example of how to build a plugin, not a builder for plugins that upstream considers examples.

Could it be renamed to something like `main-repo-plugin-builder` or similar?
