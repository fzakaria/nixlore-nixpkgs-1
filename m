From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sabnzbd: module settings, secrets management
Date: Mon, 07 Jul 2025 13:23:08 +0000
Message-ID: <416165.rc2190098688@nixpkgs.nixlore.dev>
In-Reply-To: <416165.patch.67c80a41b2f1@nixpkgs.nixlore.dev>
References: <416165@nixpkgs.nixlore.dev> <416165.patch.67c80a41b2f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416165#discussion_r2190098688
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -1296,7 +1296,7 @@
>    ./services/networking/routinator.nix
>    ./services/networking/rpcbind.nix
>    ./services/networking/rxe.nix
> -  ./services/networking/sabnzbd.nix
> +  ./services/networking/sabnzbd/default.nix

```suggestion
  ./services/networking/sabnzbd
```
