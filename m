From: "meator" <meator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j4-dmenu-desktop: unstable-2023-09-12 -> r3.2
Date: Wed, 28 Aug 2024 14:00:47 +0000
Message-ID: <319066.r2266378227@nixpkgs.nixlore.dev>
In-Reply-To: <319066@nixpkgs.nixlore.dev>
References: <319066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319066#pullrequestreview-2266378227
X-GitHub-Login: meator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hey, I'm the main dev behind the r3.0 and r3.1 releases of j4-dmenu-desktop. I have reviewed this PR and it looks like it works well. I would have strongly preferred using the newly introduced Meson build system instead of CMake as noted in [BUILDING.md](https://github.com/enkore/j4-dmenu-desktop/blob/r3.1/BUILDING.md), but both build systems should be fully functional.

Reviewed-by: meator <meator@users.noreply.github.com>
