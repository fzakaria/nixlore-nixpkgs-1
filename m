From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gabutdm: add aria2 to wrapper path and remove unused cmake
Date: Tue, 26 Mar 2024 03:12:47 +0000
Message-ID: <298659.rc1538532294@nixpkgs.nixlore.dev>
In-Reply-To: <298659.patch.876802f97c53@nixpkgs.nixlore.dev>
References: <298659@nixpkgs.nixlore.dev> <298659.patch.876802f97c53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298659#discussion_r1538532294
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/gabutdm/default.nix b/pkgs/applications/networking/gabutdm/default.nix
> @@ -15,6 +14,7 @@
>  , json-glib
>  , qrencode
>  , curl
> +, aria

```suggestion
, aria2
```

I don't understand why there was an `aria = aria2;` in all-packages.nix, it doesn't make sense...

EDIT: opened #299087.
