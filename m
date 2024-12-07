From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: restrict media filesystem permissions
Date: Sat, 07 Dec 2024 05:49:17 +0000
Message-ID: <361627.rc1874334194@nixpkgs.nixlore.dev>
In-Reply-To: <361627.patch.fd21ef2a65f3@nixpkgs.nixlore.dev>
References: <361627@nixpkgs.nixlore.dev> <361627.patch.fd21ef2a65f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361627#discussion_r1874334194
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -37,6 +37,7 @@ let
>      RestrictNamespaces = true;
>      RestrictRealtime = true;
>      RestrictSUIDSGID = true;
> +    UMask = "0027";

```suggestion
    UMask = "0077";
```
