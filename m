From: "antheas" <antheas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] handheld-daemon: init at 1.1.0
Date: Sat, 20 Jan 2024 19:31:00 +0000
Message-ID: <277661.rc1460627364@nixpkgs.nixlore.dev>
In-Reply-To: <277661.rc1460621531@nixpkgs.nixlore.dev>
References: <277661@nixpkgs.nixlore.dev> <277661.rc1460621531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277661#discussion_r1460627364
X-GitHub-Login: antheas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/handheld-daemon.nix b/nixos/modules/services/hardware/handheld-daemon.nix
> @@ -0,0 +1,43 @@
> [...]
> +  cfg = config.services.handheldDaemon;
> +in
> +{
> +  options.services.handheldDaemon = {
> +    enable = mkEnableOption "Enable Handheld Daemon";
> +
> +    user = mkOption {
> +      type = types.str;

should default to the user of the system if possible
