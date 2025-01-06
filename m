From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabinpkg: 0.10.1 -> 0.11.0, renamed from poac
Date: Mon, 06 Jan 2025 15:20:25 +0000
Message-ID: <371042.c2573330788@nixpkgs.nixlore.dev>
In-Reply-To: <371042@nixpkgs.nixlore.dev>
References: <371042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371042#issuecomment-2573330788
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @uncenter Would you be able to backport [a085732](https://github.com/NixOS/nixpkgs/commit/a085732b625e91f3420c32e423dc4d57d3aaf88b) to existing releases? The font Cabin is a bit confusing to my users: [docs.cabinpkg.com/installation](https://docs.cabinpkg.com/installation/).

That would be a breaking change without an alias, meaning it cannot be back-ported to the 24.05 release.
