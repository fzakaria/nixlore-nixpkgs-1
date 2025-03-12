From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] element-{web,desktop}: 1.11.91 -> 1.11.95
Date: Wed, 12 Mar 2025 15:30:05 +0000
Message-ID: <381196.rc1991761309@nixpkgs.nixlore.dev>
In-Reply-To: <381196.patch.8dc2f51341fd@nixpkgs.nixlore.dev>
References: <381196@nixpkgs.nixlore.dev> <381196.patch.8dc2f51341fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381196#discussion_r1991761309
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-desktop/keytar/default.nix b/pkgs/by-name/el/element-desktop/keytar/default.nix
> @@ -24,11 +24,11 @@ let
> [...]
> -  pname = "keytar";
> +  pname = "keytar-forked";
>    inherit (pinData) version;
>  
>    src = fetchFromGitHub {
> -    owner = "atom";
> +    owner = "shiftkey";
>      repo = "node-keytar";

I'm not a fan of this change, but this is what the upstream did
https://github.com/element-hq/element-desktop/pull/2172
