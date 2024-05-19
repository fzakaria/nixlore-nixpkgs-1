From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos.jackett: Listen on localhost by default and add some options
Date: Sun, 19 May 2024 16:43:03 +0000
Message-ID: <304540.rc1606066476@nixpkgs.nixlore.dev>
In-Reply-To: <304540.patch.dd8e476efe80@nixpkgs.nixlore.dev>
References: <304540@nixpkgs.nixlore.dev> <304540.patch.dd8e476efe80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304540#discussion_r1606066476
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jackett.nix b/nixos/modules/services/misc/jackett.nix
> @@ -17,6 +17,22 @@ in
>          description = "The directory where Jackett stores its data files.";
>        };
>  
> +      listenOnAllInterfaces = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          If set, listen on all public interfacts. Otherwise the address from the "Local bind address" option in the web UI will be used.

```suggestion
          If true, listen on all public interfacts. If false, the address from the "Local bind address" option in the web UI will be used.
```
