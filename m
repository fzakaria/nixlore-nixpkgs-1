From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: move trusted-user to config
Date: Wed, 26 Jun 2024 08:04:24 +0000
Message-ID: <318635.rc1654333813@nixpkgs.nixlore.dev>
In-Reply-To: <318635.patch.280e9a5ca46e@nixpkgs.nixlore.dev>
References: <318635@nixpkgs.nixlore.dev> <318635.patch.280e9a5ca46e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318635#discussion_r1654333813
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
> @@ -376,6 +375,7 @@ in
>      environment.etc."nix/nix.conf".source = nixConf;
>      nix.settings = {
>        trusted-public-keys = [ "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=" ];
> +      trusted-users = [ "root "];

```suggestion
      trusted-users = [ "root" ];
```
