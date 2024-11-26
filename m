From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networkmanager: add options to supply secrets to connection profiles based on secret files
Date: Tue, 26 Nov 2024 22:00:05 +0000
Message-ID: <352960.rc1859279271@nixpkgs.nixlore.dev>
In-Reply-To: <352960@nixpkgs.nixlore.dev>
References: <352960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352960#discussion_r1859279271
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -446,6 +463,85 @@ in
>              will be substituted into the static configuration file using [envsubst](https://github.com/a8m/envsubst).
>            '';
>          };
> +        secrets = {

I think I would prefer this to go to a separate module file since it is not part of NetworkManager. The module is already too big for my liking.
