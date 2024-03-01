From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireplumber: add `extraConfig` / `extraScripts` options for WirePlumber 0.5
Date: Fri, 01 Mar 2024 07:12:19 +0000
Message-ID: <292115.rc1508563887@nixpkgs.nixlore.dev>
In-Reply-To: <292115.rc1508560051@nixpkgs.nixlore.dev>
References: <292115@nixpkgs.nixlore.dev> <292115.rc1508560051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292115#discussion_r1508563887
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/wireplumber.nix b/nixos/modules/services/desktops/pipewire/wireplumber.nix
> @@ -24,6 +60,224 @@ in
> [...]
> +          default = { };
> +          example = {
> +            "41-celluloid-default-volume" = ''
> +              table.insert (stream_defaults.rules, {
> +                {
> +                  matches = {
> +                    {
> +                      { "application.name", "matches", "io.github.celluloid_player.Celluloid" },

This one came easily and I'm rather happy with it as well. I'll try and see if I can find similarly good examples for the others as well
