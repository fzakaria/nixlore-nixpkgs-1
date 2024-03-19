From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: guest additions resize & clipboard fixes
Date: Tue, 19 Mar 2024 13:56:37 +0000
Message-ID: <290122.rc1530422833@nixpkgs.nixlore.dev>
In-Reply-To: <290122.rc1530116875@nixpkgs.nixlore.dev>
References: <290122@nixpkgs.nixlore.dev> <290122.rc1530116875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290122#discussion_r1530422833
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
> @@ -27,6 +49,33 @@ in
> [...]
> +      type = types.bool;
> +      description = lib.mdDoc "Whether to enable clipboard support";
> +    };
> +
> +    seamless = mkOption {
> +      default = true;
> +      type = types.bool;
> +      description = lib.mdDoc "Whether to enable seamless support";

As far as I am aware, it is always started when installing the guest additions on other systems using the iso installer. Hence, I decided to start it by default as well.
