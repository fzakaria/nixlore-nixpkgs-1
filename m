From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ollama: init
Date: Fri, 29 Dec 2023 14:20:15 +0000
Message-ID: <277442.rc1438274991@nixpkgs.nixlore.dev>
In-Reply-To: <277442.rc1438141845@nixpkgs.nixlore.dev>
References: <277442@nixpkgs.nixlore.dev> <277442.rc1438141845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277442#discussion_r1438274991
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +in {
> +
> +  options = {
> +    services.ollama = {
> +      enable = lib.mkEnableOption (
> +        lib.mdDoc "Server for local large language models"
> +      );

Thank you, added
