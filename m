From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aider-chat: fix aider-chat's flake8 lint invocation for python
Date: Thu, 29 May 2025 15:15:30 +0000
Message-ID: <411827.rc2114182407@nixpkgs.nixlore.dev>
In-Reply-To: <411827.patch.9603d90c50aa@nixpkgs.nixlore.dev>
References: <411827@nixpkgs.nixlore.dev> <411827.patch.9603d90c50aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411827#discussion_r2114182407
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aider-chat/default.nix b/pkgs/development/python-modules/aider-chat/default.nix
> @@ -254,8 +255,8 @@ let
>        gitMinimal
>      ];
>  
> -    # apply our flake8‐invoke fix
> -    patches = [ ./fix-flake8-invoke.patch ];
> +    # apply flake8‐invoke fix

```suggestion
```
