From: "ceedubs" <ceedubs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Tue, 13 May 2025 02:47:15 +0000
Message-ID: <394621.rc2085826236@nixpkgs.nixlore.dev>
In-Reply-To: <394621.patch.a97b339de864@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev> <394621.patch.a97b339de864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#discussion_r2085826236
X-GitHub-Login: ceedubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/spliit.nix b/nixos/modules/services/web-apps/spliit.nix
> @@ -0,0 +1,244 @@
> [...]
> +in
> +{
> +  meta = {
> +    maintainers = with lib.maintainers; [ qvalentin ];
> +  };
> +
> +  options.services.spliit = with lib; {
> +    enable = mkEnableOption (mdDoc "Spliit bill-splitting web application");

I think that you can remove the `mdDoc` references based on https://github.com/NixOS/nixpkgs/pull/303841
