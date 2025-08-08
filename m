From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: improve scalability - reduce superfluous unit activations
Date: Fri, 08 Aug 2025 11:44:42 +0000
Message-ID: <422076.rc2262722786@nixpkgs.nixlore.dev>
In-Reply-To: <422076.rc2251260421@nixpkgs.nixlore.dev>
References: <422076@nixpkgs.nixlore.dev> <422076.rc2251260421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422076#discussion_r2262722786
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1578,29 +1575,28 @@ in
>        source = configFile;
>      };
>  
> +    # XXX replace by using the acme reload mechanism?

agree!
