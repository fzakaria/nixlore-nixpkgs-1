From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pds: init at 0.4.74, nixos/pds: init
Date: Fri, 08 Nov 2024 04:41:40 +0000
Message-ID: <350645.rc1833690795@nixpkgs.nixlore.dev>
In-Reply-To: <350645.rc1833210173@nixpkgs.nixlore.dev>
References: <350645@nixpkgs.nixlore.dev> <350645.rc1833210173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350645#discussion_r1833690795
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pds.nix b/nixos/modules/services/web-apps/pds.nix
> @@ -0,0 +1,177 @@
> [...]
> +      type = types.port;
> +      default = 3000;
> +      description = "Port to listen on";
> +    };
> +
> +    hostname = mkOption {
> +      type = types.str;
> +      description = "Instance hostname";

Linked docs, but for reference: no it shouldn't, it should be a domain name
