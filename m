From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {liboop,lsh}: drop
Date: Mon, 19 Aug 2024 19:03:16 +0000
Message-ID: <334495.rc1722227783@nixpkgs.nixlore.dev>
In-Reply-To: <334495.patch.e959525e1547@nixpkgs.nixlore.dev>
References: <334495@nixpkgs.nixlore.dev> <334495.patch.e959525e1547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334495#discussion_r1722227783
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -911,6 +912,7 @@ mapAliases ({
>    llvm_11 = throw "llvm_11 has been removed from nixpkgs"; # Added 2024-01-24
>  
>    lobster-two = google-fonts; # Added 2021-07-22
> +  lsh = throw "lsh has been removed as it is unmaintained and hasn't seen an upstream release in over a decade"; # Added 2024-08-14

Nit:

```suggestion
  lsh = throw "lsh has been removed as it had no maintainer in Nixpkgs and hasn't seen an upstream release in over a decade"; # Added 2024-08-14
```

Just to be slightly more precise about the situation, since there is unreleased upstream activity in Git.
