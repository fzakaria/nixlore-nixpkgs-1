From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apacheHttpdPackages.mod_jk: 1.2.48 -> 1.2.49, rename from tomcat_connectors
Date: Thu, 06 Jun 2024 14:20:44 +0000
Message-ID: <297826.rc1629651271@nixpkgs.nixlore.dev>
In-Reply-To: <297826.patch.e0a905ef96e5@nixpkgs.nixlore.dev>
References: <297826@nixpkgs.nixlore.dev> <297826.patch.e0a905ef96e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297826#discussion_r1629651271
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1289,6 +1289,7 @@ mapAliases ({
>    tokodon = plasma5Packages.tokodon;
>    tokyo-night-gtk = tokyonight-gtk-theme; # Added 2024-01-28
>    tootle = throw "'tootle' has been removed as it is not maintained upstream. Consider using 'tuba' instead"; # Added 2024-02-11
> +  tomcat_connectors = throw "'tomcat_connectors' has been renamed to 'apacheHttpdPackages.mod_jk'"; # Added 2024-03-21

```suggestion
  tomcat_connectors = apacheHttpdPackages.mod_jk; # Added 2024-03-21
```
