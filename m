From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: make user configurable
Date: Sun, 10 Mar 2024 14:28:33 +0000
Message-ID: <287873.rc1518867278@nixpkgs.nixlore.dev>
In-Reply-To: <287873.rc1488698297@nixpkgs.nixlore.dev>
References: <287873@nixpkgs.nixlore.dev> <287873.rc1488698297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287873#discussion_r1518867278
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
> @@ -111,9 +143,9 @@ in
> [...]
>          StateDirectory = "lldap";
>          WorkingDirectory = "%S/lldap";
> -        User = "lldap";
> -        Group = "lldap";
> -        DynamicUser = true;
> +        User = cfg.user;
> +        Group = cfg.group;
> +        DynamicUser = cfg.dynamicUser;

Honestly, I appreciate that you're marking out your own sarcasm here, but this is still not something I need in my life as part of my volunteer work. When you decide to engage with my feedback in a straightforward way, I'll be here for it.
