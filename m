From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Sun, 03 Mar 2024 18:16:40 +0000
Message-ID: <293058.rc1510344394@nixpkgs.nixlore.dev>
In-Reply-To: <293058.rc1510343037@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.rc1510343037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1510344394
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wivrn.nix b/nixos/modules/programs/wivrn.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +    services.avahi = {
> +      enable = lib.mkDefault true;
> +      publish = {
> +        enable = lib.mkDefault true;
> +        userServices = lib.mkDefault true;
> +      };
> +    };

Yes, it does require Avahi. I just found that snippet from some other package so I will modify it.
