From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.29.3 -> 3.29.6
Date: Thu, 20 Jun 2024 10:11:58 +0000
Message-ID: <317127.c2180312826@nixpkgs.nixlore.dev>
In-Reply-To: <317127@nixpkgs.nixlore.dev>
References: <317127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317127#issuecomment-2180312826
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a nondeterministic test failure in a package that doesn't even build with CMake; I can’t imagine it has anything to do with this update. Please do ping the darwin-maintainers group if you need people to look at anything on macOS; we can’t know about issues or people needing help if nobody notifies us about them.
