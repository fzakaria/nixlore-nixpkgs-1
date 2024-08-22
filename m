From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.trfl: remove
Date: Thu, 22 Aug 2024 14:11:31 +0000
Message-ID: <329976.rc1727140052@nixpkgs.nixlore.dev>
In-Reply-To: <329976.patch.e290252db8a7@nixpkgs.nixlore.dev>
References: <329976@nixpkgs.nixlore.dev> <329976.patch.e290252db8a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329976#discussion_r1727140052
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1398,6 +1398,7 @@ mapAliases ({
>    libtransmission = lib.warn (transmission3Warning {prefix = "lib";}) libtransmission_3; # Added 2024-06-10
>    transfig = fig2dev; # Added 2022-02-15
>    transifex-client = transifex-cli; # Added 2023-12-29
> +  trfl =  throw "trfl has been removed, because it has not received update for 2 years and was broken"; # Added 2024-07-25

```suggestion
  trfl =  throw "trfl has been removed, because it has not received an update for 3 years and was broken"; # Added 2024-07-25
```
