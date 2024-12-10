From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] amulet-map-editor: init at 0.10.37
Date: Tue, 10 Dec 2024 23:22:54 +0000
Message-ID: <356035.rc1879061652@nixpkgs.nixlore.dev>
In-Reply-To: <356035.patch.51915e62c3c6@nixpkgs.nixlore.dev>
References: <356035@nixpkgs.nixlore.dev> <356035.patch.51915e62c3c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356035#discussion_r1879061652
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amulet-core/default.nix b/pkgs/development/python-modules/amulet-core/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +  platformdirs,
> +  lz4,
> +
> +  pytestCheckHook,
> +  nix-update-script,
> +}:
> +let
> +  version = "1.9.26";

[1.9.27](https://github.com/Amulet-Team/Amulet-Core/releases/tag/1.9.27) released
