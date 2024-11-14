From: "YarekTyshchenko" <YarekTyshchenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cato-client: init at 5.2.1.1, nixos/cato-client: init
Date: Thu, 14 Nov 2024 17:12:41 +0000
Message-ID: <339533.rc1842610924@nixpkgs.nixlore.dev>
In-Reply-To: <339533.rc1842564762@nixpkgs.nixlore.dev>
References: <339533@nixpkgs.nixlore.dev> <339533.rc1842564762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339533#discussion_r1842610924
X-GitHub-Login: YarekTyshchenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cato-client.nix b/nixos/modules/services/networking/cato-client.nix
> @@ -0,0 +1,48 @@
> [...]
> +      enable = true;
> +      description = "Cato Networks Linux client - connects tunnel to Cato cloud";
> +      after = [ "network.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        #User = "cato-client";
> +        User = "root";

I'm a bit of a new contributor, do you have examples I can refer to? I looked at a few modules, but I'm having difficulty discerning which approach is the newest/preferred one, as modules vary in age and complexity.
What are your favourite modules that are of the highest quality in your opinion?
