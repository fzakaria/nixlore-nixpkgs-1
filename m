From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] localsend: add programs.localsend.{port,package} options + misc improvements
Date: Tue, 08 Oct 2024 15:13:38 +0000
Message-ID: <347121.rc1792071456@nixpkgs.nixlore.dev>
In-Reply-To: <347121.patch.027c4df2cb7f@nixpkgs.nixlore.dev>
References: <347121@nixpkgs.nixlore.dev> <347121.patch.027c4df2cb7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347121#discussion_r1792071456
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/localsend.nix b/nixos/modules/programs/localsend.nix
> @@ -6,20 +6,32 @@
> [...]
> +
> +    # Note that as of version v1.15 (October 2024), the port can not be
> +    # changed. However, this may change in the future.
> +    port = lib.mkOption {
> +      type = lib.types.port;
> +      default = 53317;
> +      description = "TCP and UDP port used in receive mode for incoming traffic";
> +    };

I can't say that I see the point of the option until support for this is added upstream...
