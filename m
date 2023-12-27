From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/languagetool: add jvm options
Date: Wed, 27 Dec 2023 17:25:01 +0000
Message-ID: <276692.rc1437166908@nixpkgs.nixlore.dev>
In-Reply-To: <276692.patch.571ec7031a14@nixpkgs.nixlore.dev>
References: <276692@nixpkgs.nixlore.dev> <276692.patch.571ec7031a14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276692#discussion_r1437166908
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/languagetool.nix b/nixos/modules/services/misc/languagetool.nix
> @@ -42,18 +45,29 @@ in {
> [...]
>          for supported settings.
>        '';
>      };
> +
> +    jrePackage = mkPackageOption pkgs "jre" { };
> +
> +    jvmOptions = mkOption {
> +      description = lib.mdDoc "Extra command line options for the JVM running languagetool.";

Can you add a link to the list of options in the doc string.
