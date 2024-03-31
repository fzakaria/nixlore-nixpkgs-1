From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] doc: improve fetchers overview, deduplicate readme content, follow doc conventions
Date: Sun, 31 Mar 2024 07:19:52 +0000
Message-ID: <297654.rc1545566613@nixpkgs.nixlore.dev>
In-Reply-To: <297654.rc1543758096@nixpkgs.nixlore.dev>
References: <297654@nixpkgs.nixlore.dev> <297654.rc1543758096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297654#discussion_r1545566613
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -1,88 +1,540 @@
> [...]
> +[]{#fetchurl}
> +## `fetchurl` {#sec-pkgs-fetchers-fetchurl}
> +
> +`fetchurl` returns a derivation which downloads content from a given URL and stores the unaltered contents within the Nix store.
> +
> +It uses {manpage}`curl(1)` internally, and allows its behaviour to be modified by specifying a few attributes in the argument to `fetchurl` (see the documentation for attributes `curlOpts`, `curlOptsList`, and `netrcPhase`).
> +
> +### File naming {#sec-pkgs-fetchers-fetchurl-file-naming}

Thanks! I split this PR into two, and I applied this suggestion in #300429 which is the PR with the fetchurl changes.
