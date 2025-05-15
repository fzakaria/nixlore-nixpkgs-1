From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc/rl-2505: wrangle in nixpkgs and nixos split
Date: Thu, 15 May 2025 20:36:29 +0000
Message-ID: <407453.rc2091922594@nixpkgs.nixlore.dev>
In-Reply-To: <407453.rc2091906157@nixpkgs.nixlore.dev>
References: <407453@nixpkgs.nixlore.dev> <407453.rc2091906157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407453#discussion_r2091922594
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -272,27 +294,6 @@
>  
>  - The default version of `z3` has been updated from 4.8 to 4.14, and all old versions have been dropped. Note that `fstar` still depends on specific versions, and maintains them as overrides.
>  
> -- `prometheus` has been updated from 2.55.0 to 3.1.0.

I think these should be in the Nixpkgs docs instead of the NixOS docs as they describe the package. At least this is my understanding of the doc-split...
