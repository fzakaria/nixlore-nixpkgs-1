From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/rustical: init module
Date: Sun, 20 Jul 2025 03:38:20 +0000
Message-ID: <424188.rc2217550296@nixpkgs.nixlore.dev>
In-Reply-To: <424188.rc2215640515@nixpkgs.nixlore.dev>
References: <424188@nixpkgs.nixlore.dev> <424188.rc2215640515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424188#discussion_r2217550296
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rustical.nix b/nixos/modules/services/networking/rustical.nix
> @@ -0,0 +1,162 @@
> [...]
> +      default = "rustical";
> +      description = "Group under which the rustical service runs.";
> +    };
> +  };
> +
> +  config =
> +    let
> +      dataDir = "/var/lib/rustical";

you missed addding your service in nixos/modules/module-list.nix
