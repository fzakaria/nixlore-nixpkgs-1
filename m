From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ranger: 1.9.3-unstable-2023-08-23 -> 1.9.4, update script, tag in src, rm with lib
Date: Mon, 26 May 2025 08:03:29 +0000
Message-ID: <368588.c2908908129@nixpkgs.nixlore.dev>
In-Reply-To: <368588@nixpkgs.nixlore.dev>
References: <368588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368588#issuecomment-2908908129
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Considering @toonn (in their capacity as upstream) had [previously approved](https://github.com/NixOS/nixpkgs/pull/280143#pullrequestreview-1919587858) of packaging a snapshot of master here, I believe we should revert this downgrade (and preferably backport that to 25.05, as this is a regression from 24.11), then update unstable to the latest commit.

IMO no, breaking changes between releases is fine, and while maybe this should be in release notes I think the original PR (moving to the unstable branch), from what you described, was misguided.

If we want to keep a separate version of ranger following the master branch, something like `ranger-git` or `ranger-unstable`, that is fine, but the default version should be the stable releases.
