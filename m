From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `lib.fileset.optional :: Bool -> FileSet -> FileSet`
Date: Tue, 07 Nov 2023 17:33:08 +0000
Message-ID: <266106.c1799300996@nixpkgs.nixlore.dev>
In-Reply-To: <266106@nixpkgs.nixlore.dev>
References: <266106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266106#issuecomment-1799300996
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OT: I would quite like to have `fileset.optional : Bool -> FileSet -> FileSet` such that `optional false x == fileset.empty`

Is this actually required?  You can already use lib.optional(s) and have the result coerced to a fileset.

_Originally posted by @alyssais in https://github.com/NixOS/nixpkgs/issues/265964#issuecomment-1799284288_
