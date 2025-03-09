From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 1.1.0
Date: Sun, 09 Mar 2025 14:52:59 +0000
Message-ID: <385145.rc1986343096@nixpkgs.nixlore.dev>
In-Reply-To: <385145.patch.d940cca86b98@nixpkgs.nixlore.dev>
References: <385145@nixpkgs.nixlore.dev> <385145.patch.d940cca86b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385145#discussion_r1986343096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/opencloud.nix b/nixos/modules/services/web-apps/opencloud.nix
> @@ -0,0 +1,212 @@
> [...]
> +        description = "Web interface port.";
> +      };
> +
> +      url = lib.mkOption {
> +        type = types.str;
> +        default = "https://localhost:9200";
> +        example = "https://some-hostname-or-ip:9200";
> +        description = "Web interface address.";

Same as above
