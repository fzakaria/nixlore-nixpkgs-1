From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/murmur: Drop CAP_NET_BIND_SERVICE capability
Date: Mon, 07 Sep 2026 08:14:26 +0000
Message-ID: <363816.rc3947766217@nixpkgs.nixlore.dev>
In-Reply-To: <363816@nixpkgs.nixlore.dev>
References: <363816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363816#discussion_r3947766217
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -190,6 +190,8 @@
>  ### Breaking changes {#sec-nixpkgs-release-26.11-lib-breaking}
>  
>  - `fittrackee` 1.0.0 now requires postgres with postgis. The [upgrade guide](https://docs.fittrackee.org/en/upgrading-to-1.0.0.html) has steps to prepare for this upgrade.
> +- The capability `CAP_NET_BIND_SERVICE` was removed from the module {option}`services.murmur` as it's only needed for privileged ports (lower than 1024) and there is not

I believe this is the wrong file, it should go in `nixos/doc/manual/release-notes/rl-2611.section.md`
