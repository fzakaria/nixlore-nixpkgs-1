From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/librenms: Add documentation and an option for syslog
Date: Mon, 02 Jun 2025 14:15:58 +0000
Message-ID: <410533.rc2121288344@nixpkgs.nixlore.dev>
In-Reply-To: <410533.rc2121086099@nixpkgs.nixlore.dev>
References: <410533@nixpkgs.nixlore.dev> <410533.rc2121086099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410533#discussion_r2121288344
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
> @@ -43,6 +43,11 @@ let
>      $sudo ${package}/artisan "$@"
>    '';
>  
> +  libreNMSSyslogWrapper = pkgs.writeShellScriptBin "librenms-syslog" ''
> +    cd ${package}
> +    ${package.phpPackage}/bin/php ${package}/syslog.php "$@"

Done
