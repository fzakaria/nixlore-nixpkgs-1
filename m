From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.blink-cmp: init at 0.3.1
Date: Sun, 13 Oct 2024 12:25:02 +0000
Message-ID: <348105.rc1798300784@nixpkgs.nixlore.dev>
In-Reply-To: <348105.patch.79bb6a739116@nixpkgs.nixlore.dev>
References: <348105@nixpkgs.nixlore.dev> <348105.patch.79bb6a739116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348105#discussion_r1798300784
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -199,6 +199,51 @@ in
> [...]
> +      blink-fuzzy-lib = rustPlatform.buildRustPackage {
> +        pname = "blink-fuzzy-lib";
> +        inherit version src;
> +
> +        sourceRoot = "./.";
> +
> +        cargoLock = {
> +          lockFile = ./Cargo.lock;

(I meant to comment on this line regarding the Cargo.lock error)
