From: "jamesward" <jamesward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amazon-q-cli: init at 1.7.2
Date: Mon, 17 Mar 2025 22:36:48 +0000
Message-ID: <390746.rc1999773790@nixpkgs.nixlore.dev>
In-Reply-To: <390746@nixpkgs.nixlore.dev>
References: <390746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390746#discussion_r1999773790
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/q_/q_cli/package.nix b/pkgs/by-name/q_/q_cli/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  gtk3,
> +  webkitgtk_4_1,
> +  libsoup_3,
> +  protobuf_26,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "q_cli";

Maybe this should be `amazon-q-cli` (there is a Q Desktop app which I haven't Nix'd yet so putting `cli` in the package name seems like a good idea)
