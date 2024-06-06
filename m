From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualbox guest module: `draganddrop` became `dragAndDrop`
Date: Thu, 06 Jun 2024 14:42:02 +0000
Message-ID: <317756.rc1629685058@nixpkgs.nixlore.dev>
In-Reply-To: <317756.patch.84c6aa45ea73@nixpkgs.nixlore.dev>
References: <317756@nixpkgs.nixlore.dev> <317756.patch.84c6aa45ea73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317756#discussion_r1629685058
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
> @@ -32,6 +32,12 @@ let
>  in
>  {
>    ###### interface
> +  imports = [
> +    (mkRenamedOptionModule
> +      [ "virtualisation" "virtualbox" "guest" "draganddrop" ]
> +      [ "virtualisation" "virtualbox" "guest" "dragAndDrop" ]
> +    )

```suggestion
    (mkRenamedOptionModule [ "virtualisation" "virtualbox" "guest" "draganddrop" ] [ "virtualisation" "virtualbox" "guest" "dragAndDrop" ])
```
