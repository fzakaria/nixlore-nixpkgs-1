From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactor tailscale nginx-auth module
Date: Sun, 17 Mar 2024 22:56:22 +0000
Message-ID: <293954.rc1527634265@nixpkgs.nixlore.dev>
In-Reply-To: <293954.patch.3cf6c4ddb3e9@nixpkgs.nixlore.dev>
References: <293954@nixpkgs.nixlore.dev> <293954.patch.3cf6c4ddb3e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293954#discussion_r1527634265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-auth.nix b/nixos/modules/services/networking/tailscale-auth.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +    group = mkOption {
> +      type = types.str;
> +      default = "tailscale-nginx-auth";
> +      description = lib.mdDoc "Group which runs tailscale-nginx-auth";
> +    };
> +
> +    expectedTailnet = mkOption {

That path is not even used in this module. Does it really fit here?
