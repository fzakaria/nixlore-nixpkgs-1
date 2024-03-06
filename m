From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tg: fix sending message and desktop notification
Date: Wed, 06 Mar 2024 18:03:30 +0000
Message-ID: <293815.rc1514936833@nixpkgs.nixlore.dev>
In-Reply-To: <293815.patch.210e0193bf7b@nixpkgs.nixlore.dev>
References: <293815@nixpkgs.nixlore.dev> <293815.patch.210e0193bf7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293815#discussion_r1514936833
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/tg/default.nix b/pkgs/applications/networking/instant-messengers/telegram/tg/default.nix
> @@ -12,6 +20,20 @@ buildPythonApplication rec {
>      hash = "sha256-apHd26XnOz5nak+Kz8PJPsonQfTWDyPz7Mi/tWf7zwM=";
>    };
>  
> +  patches = [
> +    # Fix sending messages
> +    # https://github.com/paul-nameless/tg/issues/305

```suggestion
    # https://github.com/paul-nameless/tg/pull/306
    # https://github.com/paul-nameless/tg/issues/305
```
