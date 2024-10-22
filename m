From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oil, oils-for-unix: 0.22.0 -> 0.23.0 and deprecate oil
Date: Tue, 22 Oct 2024 11:53:51 +0000
Message-ID: <350417.rc1810581413@nixpkgs.nixlore.dev>
In-Reply-To: <350417.patch.b8c539e68ff4@nixpkgs.nixlore.dev>
References: <350417@nixpkgs.nixlore.dev> <350417.patch.b8c539e68ff4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350417#discussion_r1810581413
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -826,6 +826,7 @@ mapAliases {
>    o = orbiton; # Added 2023-04-09
>    oathToolkit = oath-toolkit; # Added 2022-04-04
>    oauth2_proxy = throw "'oauth2_proxy' has been renamed to/replaced by 'oauth2-proxy'"; # Converted to throw 2024-10-17
> +  oil = lib.warn "Oil has been replaced with the faster native C++ version and renamed to 'oils-for-unix'. See also https://github.com/oils-for-unix/oils/wiki/Oils-Deployments" oils-for-unix; # Added 2024-10-22

Is it a drop-in-replacement?
