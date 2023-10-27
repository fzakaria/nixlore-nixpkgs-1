From: "twitchyliquid64" <twitchyliquid64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: disable log upload by default
Date: Fri, 27 Oct 2023 07:00:13 +0000
Message-ID: <263717.rc1374150065@nixpkgs.nixlore.dev>
In-Reply-To: <263717.patch.4d84f135861d@nixpkgs.nixlore.dev>
References: <263717@nixpkgs.nixlore.dev> <263717.patch.4d84f135861d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263717#discussion_r1374150065
X-GitHub-Login: twitchyliquid64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -29,6 +29,18 @@ in {
>        description = lib.mdDoc "Username or user ID of the user allowed to to fetch Tailscale TLS certificates for the node.";
>      };
>  
> +    enableLogUpload = mkOption {

Can we call this DisableLogsNoSupport or something like that? Not everyone reads the description so it would be good to get the trade-off across in the name as well.
