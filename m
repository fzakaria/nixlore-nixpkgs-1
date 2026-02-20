From: "igor-ramazanov" <igor-ramazanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Fri, 20 Feb 2026 12:45:21 +0000
Message-ID: <398667.rc2833035629@nixpkgs.nixlore.dev>
In-Reply-To: <398667.rc2730801133@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.rc2730801133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2833035629
X-GitHub-Login: igor-ramazanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix
> @@ -0,0 +1,428 @@
> [...]
> +  );
> +in
> +{
> +  options.services.headplane = {
> +    enable = mkEnableOption "Headplane";
> +    package = mkPackageOption pkgs "headplane" { };
> +
> +    debug = mkOption {

Fixed
