From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trust-dns: rebrand as hickory-dns
Date: Fri, 20 Oct 2023 13:36:57 +0000
Message-ID: <262268.rc1366987769@nixpkgs.nixlore.dev>
In-Reply-To: <262268.patch.30e7ecd8d921@nixpkgs.nixlore.dev>
References: <262268@nixpkgs.nixlore.dev> <262268.patch.30e7ecd8d921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262268#discussion_r1366987769
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -874,6 +874,7 @@ mapAliases ({
>    tokodon = plasma5Packages.tokodon;
>    tor-browser-bundle-bin = tor-browser; # Added 2023-09-23
>    transfig = fig2dev; # Added 2022-02-15
> +  trust-dns = throw "trust-dns is rebranded as hickory-dns"; # Added 2023-10-20

```suggestion
  trust-dns = hickory-dns; # Added 2023-10-20
```
This should be a noop, right?
