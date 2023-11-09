From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: avoid 'simply'
Date: Thu, 09 Nov 2023 11:18:59 +0000
Message-ID: <266434.rc1387860137@nixpkgs.nixlore.dev>
In-Reply-To: <266434.rc1387724662@nixpkgs.nixlore.dev>
References: <266434@nixpkgs.nixlore.dev> <266434.rc1387724662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266434#discussion_r1387860137
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/modularity.section.md b/nixos/doc/manual/configuration/modularity.section.md
> @@ -37,7 +37,7 @@ Note that both `configuration.nix` and `kde.nix` define the option
>  [](#opt-environment.systemPackages). When multiple modules define an
>  option, NixOS will try to *merge* the definitions. In the case of
>  [](#opt-environment.systemPackages), that's easy: the lists of
> -packages can simply be concatenated. The value in `configuration.nix` is
> +packages can be concatenated. The value in `configuration.nix` is

Yes, better. The original wording would have made sense if it then showed another example of a type with complex merging rule, but like this is kind of pointless.
