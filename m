From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: Improve descriptions of composed types that have commas
Date: Sun, 24 Dec 2023 18:46:16 +0000
Message-ID: <276271.c1868575164@nixpkgs.nixlore.dev>
In-Reply-To: <276271@nixpkgs.nixlore.dev>
References: <276271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276271#issuecomment-1868575164
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This does seem to go a bit out of hand though,

If we can't handle the "complexity" of `descriptionClass`, we must avoid natural language descriptions, and instead insist on documenting the details with links to documentation.
That might be better.

> it feels like an ad-hoc system without much foundation that just gets extended with bits when necessary.

Are you describing natural language?

> I wouldn't be surprised if more edge cases need to be patched.

Me neither, but it's somewhat rare, it seems.

-----

May I suggest to merge and move on? EDIT: Added issue #276523
