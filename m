From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] dotnet: november 2024 upgrades and infrastructure changes
Date: Thu, 14 Nov 2024 20:37:38 +0000
Message-ID: <355753.rc1842858967@nixpkgs.nixlore.dev>
In-Reply-To: <355753.rc1842841758@nixpkgs.nixlore.dev>
References: <355753@nixpkgs.nixlore.dev> <355753.rc1842841758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355753#discussion_r1842858967
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.nix b/maintainers/scripts/update.nix
> @@ -8,22 +8,24 @@
>  { package ? null
>  , maintainer ? null
>  , predicate ? null
> +, get-script ? pkg: pkg.updateScript or null

Yeah, I would just disable aliases unconditionally.

But why not just rename the `fetch-deps` to `updateScript`?
