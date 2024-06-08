From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecation of `buildGoPackage`
Date: Sat, 08 Jun 2024 13:16:52 +0000
Message-ID: <318069.c2156034207@nixpkgs.nixlore.dev>
In-Reply-To: <318069@nixpkgs.nixlore.dev>
References: <318069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318069#issuecomment-2156034207
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I'm fine with migrating if we keep the packages we have, I just don't want to see packages declared unmaintained and removed because of changes in packaging practices.

I'd argue that this isn't a change in nixpkgs packaging practices, but rather a change in the Go ecosystem that these projects didn't follow -- sometimes, because it's difficult for them to make the switch or they are not willing to, but most of the time because the upstream project is just unmaintained (no reactions to issues/PRs, no commit for several years).

I also think it is fine to remove packages, for example if their upstream project is archived, or they are unmaintained and a burden to drag along, or simply lack relevance today (compare [package acceptance criteria](https://github.com/NixOS/nixpkgs/tree/master/pkgs#quick-start-to-adding-a-package)).
