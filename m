From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.psycopg
Date: Mon, 04 Dec 2023 17:20:02 +0000
Message-ID: <271926.c1839115348@nixpkgs.nixlore.dev>
In-Reply-To: <271926@nixpkgs.nixlore.dev>
References: <271926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271926#issuecomment-1839115348
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I implemented the `refcount` marking as suggested in <https://github.com/psycopg/psycopg/issues/692> here: https://github.com/NixOS/nixpkgs/commit/7b91fb89faa09e21d057e63b8063aca25228f889

Use if needed or ignore.

Let me know if you want me to do anything else. I believe the issue is now known (to some extent) and fix will happen in either upstream or at least in `nixpkgs`! Thanks for maintaining and help!
