From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pyload: init module
Date: Fri, 19 Jan 2024 23:21:28 +0000
Message-ID: <276547.rc1459984246@nixpkgs.nixlore.dev>
In-Reply-To: <276547.patch.70d0a6e54786@nixpkgs.nixlore.dev>
References: <276547@nixpkgs.nixlore.dev> <276547.patch.70d0a6e54786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276547#discussion_r1459984246
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pyload.nix b/nixos/modules/services/networking/pyload.nix
> @@ -0,0 +1,145 @@
> [...]
> +        default = "localhost";
> +        example = "0.0.0.0";
> +        description = "Address to listen on for the web UI.";
> +      };
> +
> +      port = mkOption {
> +        type = types.port;
> +        default = 8000;

I'm not opposed to leaving this default be if this is how they document it upstream, but it seems like it would clash with a bunch of other modules.
