From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add noCentralLog option
Date: Mon, 26 Feb 2024 12:32:26 +0000
Message-ID: <291548.rc1502541373@nixpkgs.nixlore.dev>
In-Reply-To: <291548.patch.3bcb2a61a58e@nixpkgs.nixlore.dev>
References: <291548@nixpkgs.nixlore.dev> <291548.patch.3bcb2a61a58e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291548#discussion_r1502541373
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -29,6 +29,12 @@ in {
>        description = lib.mdDoc "Username or user ID of the user allowed to to fetch Tailscale TLS certificates for the node.";
>      };
>  
> +    noCentralLog = mkOption {
> +      default = false;

Now there is a double negative. I think it would be better to call it centralLog and make the default true?
