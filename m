From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages_{5,6}.miopen: fix test builds by linking gtest
Date: Sat, 30 Mar 2024 14:47:13 +0000
Message-ID: <300079.c2028093825@nixpkgs.nixlore.dev>
In-Reply-To: <300079@nixpkgs.nixlore.dev>
References: <300079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300079#issuecomment-2028093825
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you considered using `substituteInPlace` with the `--replace-fail` argument to go from `gtest_main` to `${gtest}/lib/libgtest.so ${gtest}/lib/libgtest_main.so` in one step?

You're right, in this case that would be more straightforward and maintainable. I've updated both commits, PTAL.
