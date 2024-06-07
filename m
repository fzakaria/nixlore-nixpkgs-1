From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Treewide cleanup meta description
Date: Fri, 07 Jun 2024 08:49:53 +0000
Message-ID: <317959.rc1630868685@nixpkgs.nixlore.dev>
In-Reply-To: <317959.rc1630836687@nixpkgs.nixlore.dev>
References: <317959@nixpkgs.nixlore.dev> <317959.rc1630836687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317959#discussion_r1630868685
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aucatctl/default.nix b/pkgs/applications/audio/aucatctl/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
>      '';
>  
>    meta = with lib; {
> -    description = "The aucatctl utility sends MIDI messages to control sndiod and/or aucat volumes";
> +    description = "Aucatctl utility sends MIDI messages to control sndiod and/or aucat volumes";

> Utitility that allows sending MIDI Messages....
