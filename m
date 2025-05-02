From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.hieroglyph: fix build failure
Date: Fri, 02 May 2025 22:12:06 +0000
Message-ID: <403481.c2848202297@nixpkgs.nixlore.dev>
In-Reply-To: <403481@nixpkgs.nixlore.dev>
References: <403481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403481#issuecomment-2848202297
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pretty much did:
```
$ GITHUB_TOKEN=$(pass show github_token) nix-shell -p nixpkgs-review --run "nixpkgs-review pr 403481"
$ hieroglyph-quickstart
$ [editing rst file]
$ make slides
```
The documentation has a great quickstart:
https://hieroglyph.readthedocs.io/en/latest/getting-started.html#authoring-slides

with some `rst` examples:
```rst
====================
 Presentation Title
====================

First Slide
===========

Some content on the first slide.

Second Slide
============

* A
* Bulleted
* List
```
