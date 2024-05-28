From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: 0.1-6292 -> 0.1-6658
Date: Tue, 28 May 2024 19:40:52 +0000
Message-ID: <309064.c2135981529@nixpkgs.nixlore.dev>
In-Reply-To: <309064@nixpkgs.nixlore.dev>
References: <309064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309064#issuecomment-2135981529
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For easily finding it, a discussion is happening in [this thread](https://github.com/NixOS/nixpkgs/pull/309064#discussion_r1615019940).

> Bringing back qt6.callPackage is not compatible to get rid of all-packages.nix.

https://github.com/NixOS/nixpkgs/pull/309064#discussion_r1617804002 :)

> Who added that "Check that Nix files are formatted" without telling it to everyone???

It's [only for a small subset of files](https://github.com/NixOS/nixpkgs/blob/7af44693dff0a56523149fa2abdff85d17318fe1/.github/workflows/check-nix-format.yml#L35-L48) for now, people are very eager to use the standard formatter already :). For reference, https://github.com/NixOS/nixpkgs/pull/299578 introduced it, also https://github.com/NixOS/nixpkgs/pull/313628 is relevant. Also see https://github.com/NixOS/nixpkgs/issues/322520.
