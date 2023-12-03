From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librenms-agent: init, nixos/librenms-agent: init
Date: Sun, 03 Dec 2023 13:18:37 +0000
Message-ID: <271427.rc1413078108@nixpkgs.nixlore.dev>
In-Reply-To: <271427.r1761212099@nixpkgs.nixlore.dev>
References: <271427@nixpkgs.nixlore.dev> <271427.r1761212099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271427#discussion_r1413078108
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5863,6 +5863,8 @@ with pkgs;
>  
>    librenms = callPackage ../servers/monitoring/librenms { };
>  
> +  librenms-agent = callPackage ../servers/monitoring/librenms-agent { };

Hint: move the default.nix file to pkgs/by-name/li/librenms-agent/package.nix and you can remove this line:

```suggestion
```
