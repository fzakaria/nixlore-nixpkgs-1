From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 15 Dec 2023 15:35:53 +0000
Message-ID: <272380.c1858073168@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-1858073168
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are 9 snapshots in total in this PR. This adds a total of like 20kb. Compared to the total lockfile size, this is nothing. It's true that it can be generated, but I don't see much benefit in that, as it would have to be generated for every single dependency.

Yep, but I see no reason to vendor it.

I saw lots of waiting for lock message when downloading the deps. Can they be avoided?

Does the mitm-cache fetcher works with (mitm-)proxy? It seems that's not considered.

mitm-cache print the certificate information which seems not needed.
