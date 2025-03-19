From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yew-fmt: 0.5.5 -> 0.6
Date: Wed, 19 Mar 2025 07:25:44 +0000
Message-ID: <390947.rc2002624197@nixpkgs.nixlore.dev>
In-Reply-To: <390947.rc2001535013@nixpkgs.nixlore.dev>
References: <390947@nixpkgs.nixlore.dev> <390947.rc2001535013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390947#discussion_r2002624197
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ye/yew-fmt/package.nix b/pkgs/by-name/ye/yew-fmt/package.nix
> @@ -2,22 +2,26 @@
>    lib,
>    rustfmt,
>    rustPlatform,
> +  rust-bin,

Oh, that's odd. Are you sure you used the latest nixpkgs master? I get Rust 1.85 there.
