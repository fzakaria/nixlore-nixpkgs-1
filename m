From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/languagetool: add jvm options
Date: Thu, 28 Dec 2023 18:24:16 +0000
Message-ID: <276692.rc1437821438@nixpkgs.nixlore.dev>
In-Reply-To: <276692.rc1437166908@nixpkgs.nixlore.dev>
References: <276692@nixpkgs.nixlore.dev> <276692.rc1437166908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276692#discussion_r1437821438
X-GitHub-Login: dani0854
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

Done
