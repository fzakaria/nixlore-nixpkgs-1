From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CODEOWNERS: add mattpolzin for idris2Packages
Date: Sun, 01 Sep 2024 19:44:54 +0000
Message-ID: <337967.c2323474341@nixpkgs.nixlore.dev>
In-Reply-To: <337967@nixpkgs.nixlore.dev>
References: <337967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337967#issuecomment-2323474341
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The means you will be notified on all changes for that path, however you are already a maintainer and borg/github should be requesting your review regardless and has no impact on the new merge bot.

I think this only makes sense for a path with several packages like the above idris-modules where other people might initialize new packages where neither github nor borg would notify you.

Couldn't find any doc on what should or shouldn't be added there; though a bit reluctant because there is same talk about replacing that mechanism with something else (eg, borg)
