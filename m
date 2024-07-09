From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: pin to python 3.11
Date: Tue, 09 Jul 2024 07:47:04 +0000
Message-ID: <325726.r2165357097@nixpkgs.nixlore.dev>
In-Reply-To: <325726@nixpkgs.nixlore.dev>
References: <325726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325726#pullrequestreview-2165357097
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Pinning to python 3.11 sounds like the right thing to do.

A couple of notes:

1. Your PR description is great, but the commit message is too terse.
2. I like to write this so there's a single place where we're switching from python3 to python311. Idea: add a `python3 = python311`in the let block at the too of this file. Also a a quick code comment linking to the upstream issue you mentioned: https://github.com/wxWidgets/Phoenix/issues/2104
