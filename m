From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] itch: 26.1.3 -> 26.1.9
Date: Fri, 21 Jun 2024 22:13:59 +0000
Message-ID: <320861.rc1649468529@nixpkgs.nixlore.dev>
In-Reply-To: <320861.rc1645252003@nixpkgs.nixlore.dev>
References: <320861@nixpkgs.nixlore.dev> <320861.rc1645252003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320861#discussion_r1649468529
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/butler/package.nix b/pkgs/by-name/bu/butler/package.nix

Technically, there's no need for "a separate derivation": `fetchurl` (and thus `fetchzip`) support the `meta` attribute by themselves.
But... what should I insert in there? Is there a point in doing that when all of `butler`'s and `itch-setup` meta attributes are going to be the same of `itch`'s?
Remember that in their current (PR) state, they are meant to be used only by `itch`.
