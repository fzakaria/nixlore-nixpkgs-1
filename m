From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: drop alias
Date: Thu, 12 Jun 2025 05:43:12 +0000
Message-ID: <416017.rc2141760670@nixpkgs.nixlore.dev>
In-Reply-To: <416017.rc2141756960@nixpkgs.nixlore.dev>
References: <416017@nixpkgs.nixlore.dev> <416017.rc2141756960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416017#discussion_r2141760670
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2052,7 +2052,7 @@ mapAliases {
>      'wayfireApplications-unwrapped.wlroots' has been removed
>    ''; # Add 2023-07-29
>    waypoint = throw "waypoint has been removed from nixpkgs as the upstream project was archived"; # Added 2024-04-24
> -  webkitgtk = lib.warnOnInstantiate "Explicitly set the ABI version of 'webkitgtk'" webkitgtk_4_0;
> +  webkitgtk = throw "webkitgtk has been removed from nixpkgs, set the ABI version explicitly"; # Added 2025-06-11

```suggestion
  webkitgtk = throw "'webkitgtk' attribute has been removed from nixpkgs, use attribute with ABI version set explicitly"; # Added 2025-06-11
```
