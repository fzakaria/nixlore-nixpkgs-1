From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "pdftk: use minimal jre"
Date: Thu, 15 May 2025 16:19:17 +0000
Message-ID: <407366.c2884394121@nixpkgs.nixlore.dev>
In-Reply-To: <407366@nixpkgs.nixlore.dev>
References: <407366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407366#issuecomment-2884394121
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say that how this problem looks like implies that a proper fix will need some discussion of coverage not to break some other functionality (and the impact of revert is closure size only).

BTW, form filling is _not_ GUI functionality, it is one of the subcommands of command-line `pdftk` and now I wonder whether different types of form entries might also require different dependencies.
