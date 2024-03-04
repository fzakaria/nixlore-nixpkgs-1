From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tabby: bump 0.7.0 -> 0.8.3 and add systemd service
Date: Mon, 04 Mar 2024 23:58:32 +0000
Message-ID: <292873.rc1511955523@nixpkgs.nixlore.dev>
In-Reply-To: <292873.patch.d9188fc882a4@nixpkgs.nixlore.dev>
References: <292873@nixpkgs.nixlore.dev> <292873.patch.d9188fc882a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292873#discussion_r1511955523
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tabby.nix b/nixos/modules/services/misc/tabby.nix
> @@ -0,0 +1,203 @@
> [...]
> +          - `metal`: supported on darwin aarch64 machines
> +
> +          Tabby will try and determine what type of acceleration that is
> +          already enabled in your configuration when `acceleration = null`.
> +
> +          - nixpkgs.config.cudaSupport
> +          - nixpkgs.config.rocmSupport
> +          - if stdenv.isDarwin && stdenv.isAarch64

It's unclear what this list represents.
