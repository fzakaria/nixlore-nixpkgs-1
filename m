From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chromium: add the ability to set initial preferences
Date: Tue, 05 Mar 2024 15:50:00 +0000
Message-ID: <293251.rc1513065589@nixpkgs.nixlore.dev>
In-Reply-To: <293251.patch.960f93fd4fdb@nixpkgs.nixlore.dev>
References: <293251@nixpkgs.nixlore.dev> <293251.patch.960f93fd4fdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293251#discussion_r1513065589
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
> @@ -98,6 +98,24 @@ in
> [...]
>          '';
>        };
> +
> +      initialPrefs = mkOption {
> +        type = types.attrs;
> +        description = lib.mdDoc ''
> +          Initial preferences are used to configure the browser for the first run.
> +          Unlike extraOpts, initialPrefs can be changed by users in the browser settings.

Nit
```suggestion
          Unlike {option}`programs.chromium.extraOpts`, initialPrefs can be changed by users in the browser settings.
```
