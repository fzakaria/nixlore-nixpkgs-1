From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jotta-cli: init jotta-cli
Date: Mon, 22 Apr 2024 12:43:25 +0000
Message-ID: <302570.rc1574692453@nixpkgs.nixlore.dev>
In-Reply-To: <302570.rc1571121052@nixpkgs.nixlore.dev>
References: <302570@nixpkgs.nixlore.dev> <302570.rc1571121052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302570#discussion_r1574692453
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jotta-cli.nix b/nixos/modules/services/networking/jotta-cli.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +      enable = mkEnableOption "Jottacloud Command-line Tool";
> +
> +      options = mkOption {
> +        default = [ "stdoutlog" "datadir" "%h/.jottad/" ];
> +        example = [ ];
> +        type = with types; listOf str;
> +        description = mdDoc "Command-line options passed to jottad.";

@SuperSandro2000 Merged this in manually, could you mark the requested changes as fixed?
