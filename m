From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: Fix `otool` and `install_name_tool` paths not set in settings
Date: Tue, 21 Nov 2023 17:22:20 +0000
Message-ID: <268960.c1821346916@nixpkgs.nixlore.dev>
In-Reply-To: <268960@nixpkgs.nixlore.dev>
References: <268960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268960#issuecomment-1821346916
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've cherry-picked your change as 2af613b58c9401fd7b4d270a46f22a755990fd43 and adjusted some minor things, namely to prevent a rebuild on platforms that don't use cctools.

It is on haskell-updates, the branch we use to test haskell related changes. You can track our progress via #268652 and of course also test things on that branch!
