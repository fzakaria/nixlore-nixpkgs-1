From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 18.2.4 -> 19.2.0
Date: Tue, 08 Oct 2024 11:09:07 +0000
Message-ID: <344993.rc1791673985@nixpkgs.nixlore.dev>
In-Reply-To: <344993.patch.b9b23b2a72ed@nixpkgs.nixlore.dev>
References: <344993@nixpkgs.nixlore.dev> <344993.patch.b9b23b2a72ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344993#discussion_r1791673985
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -452,6 +452,8 @@
>  
>  - The `lsh` package and the `services.lshd` module have been removed as they had no maintainer in Nixpkgs and hadn’t seen an upstream release in over a decade. It is recommended to migrate to `openssh` and `services.openssh`.
>  
> +- `ceph` has been upgraded to v19. See the [release notes](https://docs.ceph.com/en/latest/releases/squid/#v19-2-0-squid) for details and recommended upgrade procedure.

Tiny (non-blocking) nit:

```suggestion
- `ceph` has been upgraded to v19. See the [Ceph "squid" release notes](https://docs.ceph.com/en/latest/releases/squid/#v19-2-0-squid) for details and recommended upgrade procedure.
```

This adds the codename to the changelog text which is cheap but useful extra info, and also improves the link text to describe what exactly hides behind the link which aids accessibility especially for screenreaders.
