From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {liboop,lsh}: drop
Date: Tue, 20 Aug 2024 01:31:48 +0000
Message-ID: <334495.rc1722574349@nixpkgs.nixlore.dev>
In-Reply-To: <334495.patch.e959525e1547@nixpkgs.nixlore.dev>
References: <334495@nixpkgs.nixlore.dev> <334495.patch.e959525e1547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334495#discussion_r1722574349
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -311,6 +311,8 @@
>  
>  - The `services.trust-dns` module has been renamed to `services.hickory-dns`.
>  
> +- The `lsh` package and the `services.lsh` module have been removed as they had no maintainer in Nixpkgs and hadn’t seen an upstream release in over a decade. It is recommended to migrate to `openssh` and `services.openssh`.

Ah, sorry, this time *I* messed up:
```suggestion
- The `lsh` package and the `services.lshd` module have been removed as they had no maintainer in Nixpkgs and hadn’t seen an upstream release in over a decade. It is recommended to migrate to `openssh` and `services.openssh`.
```
