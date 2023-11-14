From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plausible, nixos/plausible: Add `listenAddress` option
Date: Tue, 14 Nov 2023 09:52:04 +0000
Message-ID: <266702.rc1392304738@nixpkgs.nixlore.dev>
In-Reply-To: <266702.rc1390281266@nixpkgs.nixlore.dev>
References: <266702@nixpkgs.nixlore.dev> <266702.rc1390281266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266702#discussion_r1392304738
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -180,7 +180,8 @@ in {
>        enable = true;
>      };
>  
> -    services.epmd.enable = true;
> +    # See note [plausible-needs-no-erlang-distributed-features].
> +    services.epmd.enable = false;

Done.
