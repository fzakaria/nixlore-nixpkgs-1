From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvme-rs: init
Date: Sat, 27 Sep 2025 06:58:21 +0000
Message-ID: <410730.rc2383950668@nixpkgs.nixlore.dev>
In-Reply-To: <410730.rc2383695726@nixpkgs.nixlore.dev>
References: <410730@nixpkgs.nixlore.dev> <410730.rc2383695726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410730#discussion_r2383950668
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nvme-rs.nix b/nixos/modules/services/system/nvme-rs.nix
> @@ -0,0 +1,204 @@
> [...]
> +    enable = lib.mkEnableOption "nvme-rs, a monitoring service";
> +
> +    package = lib.mkPackageOption pkgs "nvme-rs" { };
> +
> +    settings = lib.mkOption {
> +      type = types.submodule {
> +        freeformType = settingsFormat.type;
> +        options = {

Hi,

I preferred this approach because I find it clearer and more convenient for managing options separately.

Best Regards
