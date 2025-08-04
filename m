From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: improve scalability - reduce superfluous unit activations
Date: Mon, 04 Aug 2025 11:56:45 +0000
Message-ID: <422076.rc2251260421@nixpkgs.nixlore.dev>
In-Reply-To: <422076.patch.2d0a48912550@nixpkgs.nixlore.dev>
References: <422076@nixpkgs.nixlore.dev> <422076.patch.2d0a48912550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422076#discussion_r2251260421
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1578,29 +1575,28 @@ in
>        source = configFile;
>      };
>  
> +    # XXX replace by using the acme reload mechanism?

It might be possible yeah, but the constraints described in the next 2 lines will have to be reviewed. I'd say it is out of scope for this change.
