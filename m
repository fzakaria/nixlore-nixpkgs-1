From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torq: drop
Date: Sun, 24 Nov 2024 12:16:44 +0000
Message-ID: <358683.rc1855435324@nixpkgs.nixlore.dev>
In-Reply-To: <358683.patch.ce7cc9146eee@nixpkgs.nixlore.dev>
References: <358683@nixpkgs.nixlore.dev> <358683.patch.ce7cc9146eee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358683#discussion_r1855435324
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1227,6 +1227,7 @@ mapAliases {
>    tokyo-night-gtk = tokyonight-gtk-theme; # Added 2024-01-28
>    tomcat_connectors = apacheHttpdPackages.mod_jk; # Added 2024-06-07
>    tor-browser-bundle-bin = tor-browser; # Added 2023-09-23
> +  torq = throw "torq has been removed because the project went closed source";

```suggestion
  torq = throw "torq has been removed because the project went closed source"; # Added 2024-11-24
```
