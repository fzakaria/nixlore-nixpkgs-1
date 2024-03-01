From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archiveopteryx: remove
Date: Fri, 01 Mar 2024 05:13:12 +0000
Message-ID: <270449.rc1508492214@nixpkgs.nixlore.dev>
In-Reply-To: <270449.patch.c676811431b5@nixpkgs.nixlore.dev>
References: <270449@nixpkgs.nixlore.dev> <270449.patch.c676811431b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270449#discussion_r1508492214
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -76,6 +76,7 @@ mapAliases ({
>    apacheAnt_1_9 = throw "Ant 1.9 has been removed since it's not used in nixpkgs anymore"; # Added 2023-11-12
>    antimicroX = antimicrox; # Added 2021-10-31
>    arcanPackages = throw "arcanPackages was removed and its sub-attributes were promoted to top-level"; # Added 2023-11-26
> +  archiveopteryx = throw "archiveopteryx depended on an unsupported version of OpenSSL and was unmaintained";

```suggestion
  archiveopteryx = throw "archiveopteryx depended on an unsupported version of OpenSSL and was unmaintained"; # Added 2024-01-03
```

so that we know when the alias was added, and can remove it after a grace period
