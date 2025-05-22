From: "maxmosk" <maxmosk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxydetox: init at 0.12.0
Date: Thu, 22 May 2025 12:31:34 +0000
Message-ID: <409479.rc2102444449@nixpkgs.nixlore.dev>
In-Reply-To: <409479.patch.ba99d1400d8c@nixpkgs.nixlore.dev>
References: <409479@nixpkgs.nixlore.dev> <409479.patch.ba99d1400d8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409479#discussion_r2102444449
X-GitHub-Login: maxmosk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/proxydetox.nix b/nixos/modules/services/networking/proxydetox.nix
> @@ -0,0 +1,212 @@
> [...]
> +      default = "proxydetox";
> +      description = "User account under which proxydetos runs.";
> +    };
> +
> +    group = mkOption {
> +      type = types.str;
> +      default = "proxydetox";
> +      description = "Group under which proxydetos runs.";

`:s/s/x/`?
