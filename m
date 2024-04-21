From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afl: remove
Date: Sun, 21 Apr 2024 17:08:53 +0000
Message-ID: <305782.rc1573857976@nixpkgs.nixlore.dev>
In-Reply-To: <305782.patch.9fa18cfbbddb@nixpkgs.nixlore.dev>
References: <305782@nixpkgs.nixlore.dev> <305782.patch.9fa18cfbbddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305782#discussion_r1573857976
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -61,6 +61,7 @@ mapAliases ({
>    adtool = throw "'adtool' has been removed, as it was broken and unmaintained";
>    advcpmv = throw "'advcpmv' has been removed, as it is not being actively maintained and break recent coreutils."; # Added 2024-03-29
>    aether = throw "aether has been removed from nixpkgs; upstream unmaintained, security issues"; # Added 2023-10-03
> +  afl = throw "aether has been removed as the upstream project was archived. Consider using 'aflplusplus'"; # Added 2024-04-21

```suggestion
  afl = throw "'afl' has been removed as the upstream project was archived. Consider using 'aflplusplus'"; # Added 2024-04-21
```
