From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] doc: improve fetchers overview, deduplicate readme content, follow doc conventions
Date: Sat, 23 Mar 2024 03:30:06 +0000
Message-ID: <297654.rc1536551379@nixpkgs.nixlore.dev>
In-Reply-To: <297654.rc1536477030@nixpkgs.nixlore.dev>
References: <297654@nixpkgs.nixlore.dev> <297654.rc1536477030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297654#discussion_r1536551379
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -23,66 +26,444 @@ The following table shows an overview of the differences:
> [...]
> +
> +Downloads content from a given URL and stores the unaltered contents within the Nix store.
> +
> +`fetchurl` uses {manpage}`curl(1)` internally, and allows its behaviour to be modified by specifying a few attributes in the argument to `fetchurl` (see the documentation for attributes `curlOpts`, `curlOptsList`, and `netrcPhase`).
> +
> +### File naming {#sec-pkgs-fetchers-fetchurl-file-naming}
> +
> +The name of the file within the Nix store is controlled by the hash given to `fetchurl`, and also the `name` (or `pname` and `version`) values.

ah, here you are referring to hash+name, but i believe earlier you used the same wording to describe just the derivation name?
