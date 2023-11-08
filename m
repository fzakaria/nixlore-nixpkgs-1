From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.fromSource`: init
Date: Wed, 08 Nov 2023 00:49:30 +0000
Message-ID: <261732.r1719098650@nixpkgs.nixlore.dev>
In-Reply-To: <261732@nixpkgs.nixlore.dev>
References: <261732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261732#pullrequestreview-1719098650
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

That's a really valuable addition to the library, as you said because it would ease migration a lot. We may want to note that in the docstring, along the lines of

> use this to gradually migrate builds relying on `lib.sources` to `lib.fileset`

but that's no reason to block this PR.

PS: Not sure why it's still in draft mode, looks ready to me.

Reviewed-by: fricklerhandwerk <fricklerhandwerk@users.noreply.github.com>
