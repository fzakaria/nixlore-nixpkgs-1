From: "aldenparker" <aldenparker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.clipboard: init at 0.104.0
Date: Fri, 13 Jun 2025 04:40:07 +0000
Message-ID: <416333.rc2144189533@nixpkgs.nixlore.dev>
In-Reply-To: <416333.patch.f8a0d0c5c913@nixpkgs.nixlore.dev>
References: <416333@nixpkgs.nixlore.dev> <416333.patch.f8a0d0c5c913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416333#discussion_r2144189533
X-GitHub-Login: aldenparker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/clipboard.nix b/pkgs/shells/nushell/plugins/clipboard.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pkg-config,
> +  nix-update-script,
> +  fetchFromGitHub,
> +}:
> +
> +rustPlatform.buildRustPackage {
> +  pname = "nushell_plugin_clipboard";
> +  version = "0.104.0";

makes sense, will change.
