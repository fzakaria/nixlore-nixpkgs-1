From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: build from source
Date: Wed, 16 Jul 2025 11:43:03 +0000
Message-ID: <417048.c3078206851@nixpkgs.nixlore.dev>
In-Reply-To: <417048@nixpkgs.nixlore.dev>
References: <417048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417048#issuecomment-3078206851
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #416077 has landed in master, building on darwin works now (aside from the offlineCache FOD, which I don't consider to be a blocker -> see https://github.com/NixOS/nixpkgs/pull/417048#discussion_r2176023705). I've removed the binary package.

~~`electron-bin` is broken currently, but that should be resolved soon. I'll rebase again then.~~ done!

All problems with the packaging that I'm aware of are fixed now. From my end, the PR is good to be merged. :)
