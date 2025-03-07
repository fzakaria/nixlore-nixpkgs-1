From: "M0ustach3" <M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Fri, 07 Mar 2025 08:56:05 +0000
Message-ID: <387625.rc1984686810@nixpkgs.nixlore.dev>
In-Reply-To: <387625.rc1984030829@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev> <387625.rc1984030829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#discussion_r1984686810
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,841 @@
> [...]
> +        extraGroups = [ "systemd-journal" ];
> +      };
> +
> +      users.groups.${cfg.group} = lib.mapAttrs (name: lib.mkDefault) { };
> +    };
> +
> +  meta = {
> +    maintainers = with lib.maintainers; [ m0ustach3 ];

I'm not really a fan of putting the crowdsec pkg maintainers by default on there, It would be better to ask them If they want to, just in case ! You've been added to the list :)
