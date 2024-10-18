From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.mkOptions: allow arbitrary option metadata
Date: Fri, 18 Oct 2024 16:27:33 +0000
Message-ID: <341199.c2422837509@nixpkgs.nixlore.dev>
In-Reply-To: <341199@nixpkgs.nixlore.dev>
References: <341199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341199#issuecomment-2422837509
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Came up with an implementation. Could use a few more tests for corner cases and other things we care about, and docs of course. For now I'm curious about the performance impact and whether anything needs to be added to make this practical.

I think inheriting meta attributes into submodules could be nice, but that requires changes to the merge function; same for `attrTag` support (although something ad hoc could work there too, not sure if it needs to rely on its context for that anyway).
