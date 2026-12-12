From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fix H.264 stream decoding on Linux
Date: Sat, 12 Dec 2026 12:03:12 +0000
Message-ID: <581099.c7651225918@nixpkgs.nixlore.dev>
In-Reply-To: <581099@nixpkgs.nixlore.dev>
References: <581099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581099#issuecomment-7651225918
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did this code get merged? I don't see it on master at all, not even on the history of the file.

Yes, but it got undone in https://github.com/NixOS/nixpkgs/pull/581475

Discord messed up on their end and we fixed it in nixpkgs, but then Discord fixed their stuff, so the nixpkgs fix was dropped
