From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncplay: add missing options
Date: Mon, 02 Sep 2024 21:58:31 +0000
Message-ID: <338579.rc1741262776@nixpkgs.nixlore.dev>
In-Reply-To: <338579.patch.8119ec6478de@nixpkgs.nixlore.dev>
References: <338579@nixpkgs.nixlore.dev> <338579.patch.8119ec6478de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338579#discussion_r1741262776
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncplay.nix b/nixos/modules/services/networking/syncplay.nix
> @@ -53,6 +105,80 @@ in
> [...]
> 
> +      motd = mkOption {
> +        type = types.nullOr types.str;
> +        default = null;
> +        description = ''
> +          Text to display when users join. The motd will be readable in the nix store
> +          and the processlist.  If this is not intended use `motdFile` instead.
> +          Mutually exclusive with <option>services.syncplay.motdFile</option>.

We no longer use DocBook syntax; this and similar occurrences should be `` {option}`services.syncplay.motdFile` ``.
