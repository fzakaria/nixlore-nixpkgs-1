From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glitchtip: add nginx options
Date: Fri, 06 Mar 2026 21:12:19 +0000
Message-ID: <421466.rc2897895913@nixpkgs.nixlore.dev>
In-Reply-To: <421466.rc2203534731@nixpkgs.nixlore.dev>
References: <421466@nixpkgs.nixlore.dev> <421466.rc2203534731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421466#discussion_r2897895913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/glitchtip.nix b/nixos/modules/services/web-apps/glitchtip.nix
> @@ -131,6 +137,24 @@ in
>          '';
>        };
>  
> +      nginx = {
> +        createLocally = lib.mkOption {

database and redis also use createLocally. celery and gunicorn are going to be removed with Glitchtip 6.
