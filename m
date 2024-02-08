From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/realm: init
Date: Thu, 08 Feb 2024 13:35:25 +0000
Message-ID: <284419.rc1482987178@nixpkgs.nixlore.dev>
In-Reply-To: <284419.patch.76b5481df72d@nixpkgs.nixlore.dev>
References: <284419@nixpkgs.nixlore.dev> <284419.patch.76b5481df72d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284419#discussion_r1482987178
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/realm.nix b/nixos/tests/realm.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  nodes.machine = { pkgs, ... }: {
> +    services.nginx = {
> +      enable = true;
> +      statusPage = true;
> +    };
> +    # realm need DNS resolv server to run or use config.dns.nameserver

Shall this be enforced in the module?
