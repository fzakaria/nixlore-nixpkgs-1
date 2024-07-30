From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] Should "unused code" that are "useful" in a file be removed (or commented out)?
Date: Tue, 30 Jul 2024 16:58:39 +0000
Message-ID: <331085.c2258803870@nixpkgs.nixlore.dev>
In-Reply-To: <331085@nixpkgs.nixlore.dev>
References: <331085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331085#issuecomment-2258803870
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. I read `maintainers = with lib.maintainers; [ ];` as a friendly open invitation, while `maintainers = [ ];` as a sad state of reality.

We have many instances of packages maintained by a single silent-retired being - see #290642.
This is a sadder state of reality, imho.

Further, I could argue that the biggest barrier to being a Nixpkgs maintainer is having a GitHub account.

To not derail this conversation, I refer to this link: #327779
