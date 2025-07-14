From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm.fetchDeps: ensure consistent permissions, add versioning
Date: Mon, 14 Jul 2025 12:08:18 +0000
Message-ID: <422975.rc2204738299@nixpkgs.nixlore.dev>
In-Reply-To: <422975.rc2204693393@nixpkgs.nixlore.dev>
References: <422975@nixpkgs.nixlore.dev> <422975.rc2204693393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422975#discussion_r2204738299
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -444,6 +444,7 @@ stdenv.mkDerivation (finalAttrs: {
>    pnpmDeps = pnpm.fetchDeps {
>      inherit (finalAttrs) pname version src;
>      hash = "...";
> +    fetcherVersion = 2;

I'm not sure if changing it after the merge is worth it, it seems to be a minor thing to me and would cause merge conflicts for (probably) tens of PRs
