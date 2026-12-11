From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slippi-launcher: init at 2.15.2
Date: Fri, 11 Dec 2026 05:06:50 +0000
Message-ID: <600345.rc4883398651@nixpkgs.nixlore.dev>
In-Reply-To: <600345.r6293218702@nixpkgs.nixlore.dev>
References: <600345@nixpkgs.nixlore.dev> <600345.r6293218702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600345#discussion_r4883398651
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211050650.Jlb_ve13vjzTV_ljv4nDtPTHIuT9MqzsHdZyFfZbPVg@z>

> diff --git a/pkgs/by-name/sl/slippi-launcher/package.nix b/pkgs/by-name/sl/slippi-launcher/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  lib,
> +  appimageTools,
> +  fetchurl,
> +}:
> +
> +appimageTools.wrapType2 (finalAttrs: {
> +  pname = "slippi-launcher";

if you are to stick with the appimage (which I recommend against) this needs the `-bin` suffix
