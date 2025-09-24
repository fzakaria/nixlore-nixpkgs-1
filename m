From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvme-rs: init
Date: Wed, 24 Sep 2025 11:53:05 +0000
Message-ID: <410730.rc2375531412@nixpkgs.nixlore.dev>
In-Reply-To: <410730.patch.74a08886b1ae@nixpkgs.nixlore.dev>
References: <410730@nixpkgs.nixlore.dev> <410730.patch.74a08886b1ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410730#discussion_r2375531412
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nvme-rs.nix b/nixos/modules/services/system/nvme-rs.nix
> @@ -0,0 +1,204 @@
> [...]
> +  inherit (lib) types;
> +  cfg = config.services.nvme-rs;
> +  opt = options.services.nvme-rs;
> +  settingsFormat = pkgs.formats.toml { };
> +in
> +{
> +  options.services.nvme-rs = {
> +    enable = lib.mkEnableOption "NVMe monitoring service";

```suggestion
    enable = lib.mkEnableOption "nvme-rs, a NVMe monitoring service";
```
