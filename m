From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] DocBook schemas: refactor to the unified `docbook` package, add 5.1 and 5.2
Date: Mon, 18 Nov 2024 02:49:53 +0000
Message-ID: <351706.c2481827695@nixpkgs.nixlore.dev>
In-Reply-To: <351706@nixpkgs.nixlore.dev>
References: <351706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351706#issuecomment-2481827695
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After hitting my head a bunch of times, I reached this solution:

https://github.com/NixOS/nixpkgs/pull/356852

Summarizing a bit, it creates various derivations (one for each version) and puts them all in the `passthru.versions` attribute.

Maybe it can be useful as an inspiration!

Afaicr, in-memoriam @amjoseph created something similar, but by creating extra functions in `/lib`: https://github.com/museoa/nixpkgs/tree/from-amjoseph
