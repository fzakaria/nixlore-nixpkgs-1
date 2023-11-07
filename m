From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.fileset.maybeMissing`: init
Date: Tue, 07 Nov 2023 17:23:48 +0000
Message-ID: <265964.c1799284288@nixpkgs.nixlore.dev>
In-Reply-To: <265964@nixpkgs.nixlore.dev>
References: <265964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265964#issuecomment-1799284288
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OT: I would quite like to have `fileset.optional : Bool -> FileSet -> FileSet` such that `optional false x == fileset.empty`

Is this actually required?  You can already use lib.optional(s) and have the result coerced to a fileset.
