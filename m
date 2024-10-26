From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/duckdns: init module
Date: Sat, 26 Oct 2024 13:24:34 +0000
Message-ID: <294489.rc1817851243@nixpkgs.nixlore.dev>
In-Reply-To: <294489.patch.9563f469c17e@nixpkgs.nixlore.dev>
References: <294489@nixpkgs.nixlore.dev> <294489.patch.9563f469c17e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294489#discussion_r1817851243
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/duckdns.nix b/nixos/modules/services/misc/duckdns.nix
> @@ -0,0 +1,85 @@
> [...]
> +  ...
> +}:
> +let
> +  cfg = config.services.duckdns;
> +in
> +{
> +  options.services.duckdns = {
> +    enable = lib.mkEnableOption ("DuckDNS Dynamic DNS Client");

No need for parenthesis around the mkEnableOption argument string.
