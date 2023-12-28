From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadcode: remove
Date: Thu, 28 Dec 2023 16:42:42 +0000
Message-ID: <277363.rc1437776138@nixpkgs.nixlore.dev>
In-Reply-To: <277363.patch.0b657480f7de@nixpkgs.nixlore.dev>
References: <277363@nixpkgs.nixlore.dev> <277363.patch.0b657480f7de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277363#discussion_r1437776138
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -187,6 +187,7 @@ mapAliases ({
>    dagger = throw "'dagger' has been removed from nixpkgs, as the trademark policy of the upstream project is incompatible"; # Added 2023-10-16
>    dart_stable = dart; # Added 2020-01-15
>    dat = nodePackages.dat;
> +  deadcode = throw "'deadcode' has been removed from nixpkgs as upstream is unmaintained. The official go/x/tools/deadcode is part of the 'gotools' package"; # Added 2023-10-09

```suggestion
  deadcode = throw "'deadcode' has been removed, as upstream is abandoned since 2019-04-27. Use the official deadcode from 'gotools' package."; # Added 2023-10-09
```
