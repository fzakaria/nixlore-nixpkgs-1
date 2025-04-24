From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Thu, 24 Apr 2025 04:35:21 +0000
Message-ID: <361571.rc2057516306@nixpkgs.nixlore.dev>
In-Reply-To: <361571.patch.8f5d24c1b2a4@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.patch.8f5d24c1b2a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2057516306
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
> @@ -0,0 +1,433 @@
> [...]
> +
> +    pihole = mkOption {
> +      type = types.package;
> +      default = piholeScript;
> +      internal = true;
> +      description = "Pi-hole admin script";
> +    };
> +

I can't think of why someone would want to do this, but maybe having this be an external option is a good idea in case someone wants a different admin script.

Now that I'm thinking about it, this probably should stay internal, but I'll leave this comment in case anyone else thinks otherwise.
