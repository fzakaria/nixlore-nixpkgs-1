From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlclient: init at 4.16.0
Date: Wed, 07 Aug 2024 17:30:10 +0000
Message-ID: <293173.rc1707519320@nixpkgs.nixlore.dev>
In-Reply-To: <293173.patch.45b62c22ea46@nixpkgs.nixlore.dev>
References: <293173@nixpkgs.nixlore.dev> <293173.patch.45b62c22ea46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293173#discussion_r1707519320
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/tlclient/default.nix b/pkgs/applications/networking/remote/tlclient/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +      icon = "tlclient";
> +      comment = meta.description;
> +      type = "Application";
> +      categories = [ "Network" "RemoteAccess" ];
> +    })
> +  ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
tracking issue: #292468
