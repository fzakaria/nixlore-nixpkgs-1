From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnsmasq: add config option to retrive config file path
Date: Sun, 12 Jan 2025 09:53:49 +0000
Message-ID: <373068.rc1912411029@nixpkgs.nixlore.dev>
In-Reply-To: <373068.patch.31b45a92d87e@nixpkgs.nixlore.dev>
References: <373068@nixpkgs.nixlore.dev> <373068.patch.31b45a92d87e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373068#discussion_r1912411029
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnsmasq.nix b/nixos/modules/services/networking/dnsmasq.nix
> @@ -99,6 +99,14 @@ in
>          '';
>        };
>  
> +      finalConfigFile = lib.mkOption {
> +        type = lib.types.path;
> +        readOnly = true;
> +        description = ''
> +          Path to the configuration fle of dnsmasq.

s/fle/file/
