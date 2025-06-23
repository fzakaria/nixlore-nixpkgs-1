From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/refind: init module
Date: Mon, 23 Jun 2025 08:50:24 +0000
Message-ID: <414394.rc2161068848@nixpkgs.nixlore.dev>
In-Reply-To: <414394.patch.be874803794b@nixpkgs.nixlore.dev>
References: <414394@nixpkgs.nixlore.dev> <414394.patch.be874803794b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414394#discussion_r2161068848
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/refind/refind.nix b/nixos/modules/system/boot/loader/refind/refind.nix
> @@ -0,0 +1,118 @@
> [...]
> +{
> +  meta = {
> +    inherit (pkgs.refind.meta) maintainers;
> +  };
> +
> +  options = {
> +    boot.loader.refind = {
> +      enable = mkEnableOption "the rEFInd boot loader";

Need a package option.
