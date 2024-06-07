From: "useranon350" <useranon350@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Arcan updates
Date: Fri, 07 Jun 2024 04:12:54 +0000
Message-ID: <310831.c2153875882@nixpkgs.nixlore.dev>
In-Reply-To: <310831@nixpkgs.nixlore.dev>
References: <310831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310831#issuecomment-2153875882
X-GitHub-Login: useranon350
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like a workaround rather than a real fixup. I will keep it this way.

Yes, but it allows keeping Tracy support mostly functional, with only the libunwind backtraces not working. It should also be solvable by correctly adding libunwind to the build/runtime dependencies, but I don't know enough about Nix to debug why the obvious approach was not working.
