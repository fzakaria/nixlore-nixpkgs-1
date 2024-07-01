From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pretix: 2024.5.0 -> 2024.6.0
Date: Mon, 01 Jul 2024 18:13:20 +0000
Message-ID: <323781.rc1661389420@nixpkgs.nixlore.dev>
In-Reply-To: <323781.patch.7420d9dbb8fa@nixpkgs.nixlore.dev>
References: <323781@nixpkgs.nixlore.dev> <323781.patch.7420d9dbb8fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323781#discussion_r1661389420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sentry-sdk/default.nix b/pkgs/development/python-modules/sentry-sdk/default.nix
> @@ -1,136 +1,199 @@
> [...]
> -      "tests/test_transport.py"
> -    ];
> -
>    pythonImportsCheck = [ "sentry_sdk" ];
>  
>    meta = with lib; {
> -    description = "Python SDK for Sentry.io";
> +    description = "The official Python SDK for Sentry.io";

```suggestion
    description = "Official Python SDK for Sentry.io";
```
