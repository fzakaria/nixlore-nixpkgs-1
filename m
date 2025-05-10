From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antares: 0.7.29 -> 0.7.35
Date: Sat, 10 May 2025 03:48:55 +0000
Message-ID: <405372.c2868308328@nixpkgs.nixlore.dev>
In-Reply-To: <405372@nixpkgs.nixlore.dev>
References: <405372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405372#issuecomment-2868308328
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/hatch01/nixpkgs/pull/1 and https://github.com/antares-sql/antares/pull/988

There are a few important things to note here:
- we don't need to pressure or wait for the upstream maintainers to merge our upstream pr or create a new tag/release with it
- and this doesn't effect us even if upstream rejects the PR or the pr author deletes their branch/fork of nixpkgs (in this case me)
- as the commit still is cached by github, so the link will never link rot.
- and once this is in nixpkgs at some point cache.nixos.org will cache the patch file url as well. (idk exactly when)

and we shaved off ~1.3mb from every nixpkgs checkout
