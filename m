From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tootle: remove
Date: Sun, 11 Feb 2024 01:46:27 +0000
Message-ID: <285047.rc1485414224@nixpkgs.nixlore.dev>
In-Reply-To: <285047.patch.f432130f0f1f@nixpkgs.nixlore.dev>
References: <285047@nixpkgs.nixlore.dev> <285047.patch.f432130f0f1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285047#discussion_r1485414224
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -948,6 +948,7 @@ mapAliases ({
>    tkcvs = tkrev; # Added 2022-03-07
>    tokodon = plasma5Packages.tokodon;
>    tor-browser-bundle-bin = tor-browser; # Added 2023-09-23
> +  tootle = throw "'tootle' has been removed as it has been archived upstream. Consider using 'tuba' instead"; # Added 2024-01-31

The repo is actually moved to [gitlab.g.o](https://gitlab.gnome.org/World/tootle), though the new repo is also quite dead and the original author now actually [involves](https://gitlab.gnome.org/World/tootle/-/issues/1#note_1711833) in tuba :shrug: 

```suggestion
  tootle = throw "'tootle' has been removed as it is not maintained upstream. Consider using 'tuba' instead"; # Added 2024-02-11
  tor-browser-bundle-bin = tor-browser; # Added 2023-09-23
```
