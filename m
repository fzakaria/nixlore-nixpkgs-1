From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Dex support remote postgresql
Date: Sat, 28 Oct 2023 21:16:22 +0000
Message-ID: <263900.rc1375322776@nixpkgs.nixlore.dev>
In-Reply-To: <263900.patch.86dd074daf86@nixpkgs.nixlore.dev>
References: <263900@nixpkgs.nixlore.dev> <263900.patch.86dd074daf86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263900#discussion_r1375322776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dex.nix b/nixos/modules/services/web-apps/dex.nix
> @@ -119,7 +137,8 @@ in
>          RestrictRealtime = true;
>          RestrictSUIDSGID = true;
>          SystemCallArchitectures = "native";
> -        SystemCallFilter = [ "@system-service" "~@privileged @setuid @keyring" ];
> +        SystemCallFilter =
> +          [ "@system-service" "~@privileged @setuid @keyring" ];

```suggestion
        SystemCallFilter = [ "@system-service" "~@privileged @setuid @keyring" ];
```
