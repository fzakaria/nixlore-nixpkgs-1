From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] authentik: 2024.6.4 -> 2024.12.1
Date: Tue, 10 Dec 2024 14:30:58 +0000
Message-ID: <363930.rc1878206149@nixpkgs.nixlore.dev>
In-Reply-To: <363930.patch.813e4811fdcc@nixpkgs.nixlore.dev>
References: <363930@nixpkgs.nixlore.dev> <363930.patch.813e4811fdcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363930#discussion_r1878206149
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/outposts.nix b/pkgs/by-name/au/authentik/outposts.nix
> @@ -2,4 +2,5 @@
>  {
>    ldap = callPackage ./ldap.nix { };
>    radius = callPackage ./radius.nix { };
> +  proxy = callPackage ./proxy.nix { };

```suggestion
  proxy = callPackage ./proxy.nix { };
  radius = callPackage ./radius.nix { };
```
