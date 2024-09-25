From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taler-{sync,challenger}: add aliases
Date: Wed, 25 Sep 2024 15:33:52 +0000
Message-ID: <339528.rc1775463346@nixpkgs.nixlore.dev>
In-Reply-To: <339528.patch.7edb25d28418@nixpkgs.nixlore.dev>
References: <339528@nixpkgs.nixlore.dev> <339528.patch.7edb25d28418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339528#discussion_r1775463346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -224,6 +224,7 @@ mapAliases ({
>    cawbird = throw "cawbird has been abandoned upstream and is broken anyways due to Twitter closing its API";
>    ccloud-cli = throw "ccloud-cli has been removed, please use confluent-cli instead"; # Added 2023-06-09
>    certmgr-selfsigned = certmgr; # Added 2023-11-30
> +  challenger = throw "'challenger' has been renamed to/replaced by 'taler-challenger'"; # Added 2024-09-04

```suggestion
  challenger = taler-challenger; # Added 2024-09-04
```
