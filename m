From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pretix: say what it is in the "enable" docstring
Date: Wed, 27 Mar 2024 17:12:11 +0000
Message-ID: <299540.rc1541516445@nixpkgs.nixlore.dev>
In-Reply-To: <299540.patch.564883aab618@nixpkgs.nixlore.dev>
References: <299540@nixpkgs.nixlore.dev> <299540.patch.564883aab618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299540#discussion_r1541516445
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pretix.nix b/nixos/modules/services/web-apps/pretix.nix
> @@ -63,7 +63,7 @@ in
>    };
>  
>    options.services.pretix = {
> -    enable = mkEnableOption "pretix";
> +    enable = mkEnableOption "pretix, a ticket shop application for conferences, festivals, concerts, etc.";

```suggestion
    enable = mkEnableOption "Pretix, a ticket shop application for conferences, festivals, concerts, etc.";
```
