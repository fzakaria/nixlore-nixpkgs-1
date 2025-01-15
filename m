From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: move paperless-manage to proper systemPackage
Date: Wed, 15 Jan 2025 20:32:52 +0000
Message-ID: <367496.rc1917298477@nixpkgs.nixlore.dev>
In-Reply-To: <367496.patch.36a3c6c11df8@nixpkgs.nixlore.dev>
References: <367496@nixpkgs.nixlore.dev> <367496.patch.36a3c6c11df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367496#discussion_r1917298477
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -94,14 +100,13 @@ in
> [...]
> -        exist and updated if the Paperless package has changed.
> +        When started, the Paperless database is automatically created if it doesn't exist
> +        and updated if the Paperless package has changed.
>          Both tasks are achieved by running a Django migration.
>  
> -        A script to manage the Paperless instance (by wrapping Django's manage.py) is linked to
> -        `''${dataDir}/paperless-manage`.
> +        A script to manage the Paperless-ngx instance (by wrapping Django's manage.py) is available as paperless-manage.

```suggestion
        A script to manage the Paperless-ngx instance (by wrapping Django's manage.py) is available as `paperless-manage`.
```
