From: "andrew-field" <andrew-field@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slippi-launcher: init at 2.15.2
Date: Fri, 11 Dec 2026 11:48:42 +0000
Message-ID: <600345.rc4887238622@nixpkgs.nixlore.dev>
In-Reply-To: <600345.rc4883398651@nixpkgs.nixlore.dev>
References: <600345@nixpkgs.nixlore.dev> <600345.rc4883398651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600345#discussion_r4887238622
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

I tried to build it from source but it is a nightmare, at least I can't do it, so made this request.
