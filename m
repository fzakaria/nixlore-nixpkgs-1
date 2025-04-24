From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Thu, 24 Apr 2025 19:50:39 +0000
Message-ID: <361571.rc2059125715@nixpkgs.nixlore.dev>
In-Reply-To: <361571.rc2057523869@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.rc2057523869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2059125715
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
> @@ -0,0 +1,433 @@
> [...]
> +      '';
> +      default = 0;
> +      example = "3";
> +    };
> +
> +    openFirewall = mkOption {
> +      type = types.bool;
> +      default = true;

I can imagine you might not want to open the firewall if you're testing something for example, but yeah I do agree it's not really useful without it. To me, as you said, it's better to be explicit.
