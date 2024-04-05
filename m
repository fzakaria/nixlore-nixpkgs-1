From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigbee2mqtt: 1.36.0 -> 1.36.1
Date: Fri, 05 Apr 2024 20:58:27 +0000
Message-ID: <301923.rc1554290427@nixpkgs.nixlore.dev>
In-Reply-To: <301923.patch.29a85a180bc6@nixpkgs.nixlore.dev>
References: <301923@nixpkgs.nixlore.dev> <301923.patch.29a85a180bc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301923#discussion_r1554290427
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/zigbee2mqtt/default.nix b/pkgs/servers/zigbee2mqtt/default.nix
> @@ -9,16 +9,16 @@
> [...]
> -    hash = "sha256-Eyp6VQAt0bd3rXovoaUvTuEY8E67cI5vFadpClhHcrA=";
> +    hash = "sha256-LZ25EWO4cOVnF0bWFKwGfnX7kpzNafp1X6+/JYxn6Ek=";
>    };
>  
> -  npmDepsHash = "sha256-Kr2gjCMf7yRldvLImuU92sN7a4T2ARFcTshwGOWX+zw=";
> +  npmDepsHash = "sha256-6EorAqPLusWAEfTePn+O+tgZcv3g82mkPs2hSHPRRfo=";
>  
>    nodejs = nodejs_18;

```suggestion
  nodejs = nodejs_21;
```
Upstream supports up to `nodejs_21`:
https://github.com/Koenkk/zigbee2mqtt/blob/master/package.json#L11C29-L11C31

Wouldn't be a good idea to take the opportunity to upgrade this?

I have tested the build and it builds with `nodejs_21`.
