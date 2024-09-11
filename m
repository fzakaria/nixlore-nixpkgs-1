From: "joshheinrichs-shopify" <joshheinrichs-shopify@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgee, libgda, zile: fix compiling with clang
Date: Wed, 11 Sep 2024 18:06:45 +0000
Message-ID: <341109.c2344349702@nixpkgs.nixlore.dev>
In-Reply-To: <341109@nixpkgs.nixlore.dev>
References: <341109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341109#issuecomment-2344349702
X-GitHub-Login: joshheinrichs-shopify
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible it is using old generated C files from the tarball? Would autoreconfHook fix that?

good question! i tried blindly applying this to libgee + zile too, but it didn't resolve the issue. seems like this is an open issue in vala? https://gitlab.gnome.org/GNOME/vala/-/issues/1413 ignoring the error seems to be the recommendation for now.
