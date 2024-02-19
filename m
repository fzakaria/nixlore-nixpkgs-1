From: "cguentherTUChemnitz" <cguentherTUChemnitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-screenrec: unstable-2023-09-17 -> 0.1.3
Date: Mon, 19 Feb 2024 13:18:21 +0000
Message-ID: <273965.c1952434166@nixpkgs.nixlore.dev>
In-Reply-To: <273965@nixpkgs.nixlore.dev>
References: <273965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273965#issuecomment-1952434166
X-GitHub-Login: cguentherTUChemnitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i requested a new release for wl-screenrec, since they already merged AV1 vaapi encode support, but it was not in the release of 0.1.2.

So they now released 0.1.3 even with AV1 support. I locally tested it with overwriting the nix-package on my AMD 7840HS Lenovo ideapad pro 5 and it worked like a charm.

Can we version bump here in best case directly to 0.1.3?
