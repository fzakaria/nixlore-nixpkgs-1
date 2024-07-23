From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Tue, 23 Jul 2024 08:26:58 +0000
Message-ID: <310474.rc1687647052@nixpkgs.nixlore.dev>
In-Reply-To: <310474.rc1687646381@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev> <310474.rc1687646381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#discussion_r1687647052
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/todesk.nix b/nixos/modules/services/monitoring/todesk.nix
> @@ -0,0 +1,43 @@
> [...]
> +in
> +
> +{
> +
> +  ###### interface
> +  options = {
> +
> +    services.todesk.enable = lib.mkEnableOption "ToDesk daemon";

You should at least add a `package` option
