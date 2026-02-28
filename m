From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vectorscan: fix building with clang on linux
Date: Sat, 28 Feb 2026 16:28:21 +0000
Message-ID: <359857.c3977382787@nixpkgs.nixlore.dev>
In-Reply-To: <359857@nixpkgs.nixlore.dev>
References: <359857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359857#issuecomment-3977382787
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ifunc stuff is only relevant for version 5.4.11 and before. Since 5.4.12 they are no longer using ifunc.

I upstreamed what this PR tried to fix in `cmake/build_wrapper.sh`. It can be found at https://github.com/VectorCamp/vectorscan/commit/44dc317d9d278cb6b2cacb43d33a1ab3b9197463.

Once all pkgsLLVM.vectorscan dependencies are building again, I (or someone else) can create a new PR to vendor the aforementioned patch.
