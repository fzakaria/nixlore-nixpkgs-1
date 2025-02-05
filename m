From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnissa-horizon-client: init at 2412.0.0
Date: Wed, 05 Feb 2025 19:06:54 +0000
Message-ID: <377554.rc1943524098@nixpkgs.nixlore.dev>
In-Reply-To: <377554.patch.65569dc14b62@nixpkgs.nixlore.dev>
References: <377554@nixpkgs.nixlore.dev> <377554.patch.65569dc14b62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377554#discussion_r1943524098
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/vmware-horizon-client/default.nix b/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
> @@ -126,6 +126,7 @@ let
>    };
>  
>  in
> +builtins.trace "`vmware-horizon-client` is being replaced with `omnissa-horizon-client`"

```suggestion
```
we can't do that as it breaks ofborg
