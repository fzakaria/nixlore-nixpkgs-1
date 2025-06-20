From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/attrsets: make getFirstOutput support strings
Date: Fri, 20 Jun 2025 20:46:01 +0000
Message-ID: <410779.c2992810627@nixpkgs.nixlore.dev>
In-Reply-To: <410779@nixpkgs.nixlore.dev>
References: <410779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410779#issuecomment-2992810627
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it's close.

The `lib.getFirstOutput` commit should come with a test case and a documentation update.
Normally we/`lib` maintainers would recommend a separate PR for `lib` changes, but the other commits aren't any more urgent so it may be ok to keep it here.
(Unfortunately `getFirstOutput` has no direct tests, so we're overdue for creating some. Can be added to `lib/tests/misc.nix`)

The `buildRustCrate` commit seems fine, but a little explanation in the commit message would be good for other maintainers to understand the change.

The `outputInclude` docs look ok to me.
