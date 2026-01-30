From: "fooker" <fooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/perses: init
Date: Fri, 30 Jan 2026 15:17:09 +0000
Message-ID: <411771.rc2746761880@nixpkgs.nixlore.dev>
In-Reply-To: <411771.rc2532723630@nixpkgs.nixlore.dev>
References: <411771@nixpkgs.nixlore.dev> <411771.rc2532723630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411771#discussion_r2746761880
X-GitHub-Login: fooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/perses.nix b/nixos/modules/services/monitoring/perses.nix
> @@ -0,0 +1,126 @@
> [...]
> +      type = types.str;
> +      default = "";
> +      description = ''
> +        Address to listen on. Empty string will listen on all interfaces.
> +      '';
> +    };
> +
> +    settings = mkOption {

I have some code for this in the pipeline. Another route is to have build support for the cue modules.
I'd like to do this, but move it to another PR.
