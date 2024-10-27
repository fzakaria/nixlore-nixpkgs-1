From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: harden systemd unit, add more options.
Date: Sun, 27 Oct 2024 17:10:06 +0000
Message-ID: <350737.rc1818143198@nixpkgs.nixlore.dev>
In-Reply-To: <350737.rc1814746094@nixpkgs.nixlore.dev>
References: <350737@nixpkgs.nixlore.dev> <350737.rc1814746094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350737#discussion_r1818143198
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/victoriametrics/default.nix b/nixos/modules/services/databases/victoriametrics/default.nix
> @@ -0,0 +1,186 @@
> [...]
> +      description = ''
> +        Port to listen on.
> +      '';
> +    };
> +
> +    listenAddress = mkOption {
> +      type = types.str;
> +      default = "0.0.0.0";

To me this seems a little over the top, I think it's perfectly fine to stick to the victoriametrics way of configuring things here.
