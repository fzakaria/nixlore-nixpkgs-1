From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadcode: remove
Date: Thu, 28 Dec 2023 20:08:08 +0000
Message-ID: <277363.rc1437861702@nixpkgs.nixlore.dev>
In-Reply-To: <277363.rc1437847536@nixpkgs.nixlore.dev>
References: <277363@nixpkgs.nixlore.dev> <277363.rc1437847536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277363#discussion_r1437861702
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -187,6 +187,7 @@ mapAliases ({
>    dagger = throw "'dagger' has been removed from nixpkgs, as the trademark policy of the upstream project is incompatible"; # Added 2023-10-16
>    dart_stable = dart; # Added 2020-01-15
>    dat = nodePackages.dat;
> +  deadcode = throw "'deadcode' has been removed, as upstream is abandoned since 2019-04-27. Use the official deadcode from 'gotools' package."; # Added 2023-10-09

Fixed it.
