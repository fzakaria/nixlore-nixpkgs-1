From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ejabberd: unpin erlang
Date: Sat, 11 Jan 2025 14:29:50 +0000
Message-ID: <371148.c2585286639@nixpkgs.nixlore.dev>
In-Reply-To: <371148@nixpkgs.nixlore.dev>
References: <371148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371148#issuecomment-2585286639
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do see one other place where a different erlang can leak in, but given that ejabberd is now unpinned it would be 27 in both places. Opened https://github.com/NixOS/nixpkgs/pull/372942

Otherwise, I'm not sure how I can help here without a test case. I don't use ejabberd and don't have the bandwidth to do an entire setup to try and reproduce.
