From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Megasync_and_megacmd_refuse_to_build,_because_package_?= =?utf-8?q?=E2=80=98freeimage-unstable-2021-11-01=E2=80=99_is_marked_as_in?= =?utf-8?q?secure?=
Date: Fri, 23 Feb 2024 22:15:00 +0000
Message-ID: <290949.c1962073076@nixpkgs.nixlore.dev>
In-Reply-To: <290949@nixpkgs.nixlore.dev>
References: <290949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290949#issuecomment-1962073076
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, i'm a little busy right now but it seems like it could be fixed by updating the freeimage derivation and unmarking it as unsecure.

I'd say that's probably my biggest gripe with nixos, not being able to update my whole system because megasync (or one of a few packages) broke again, having a temporary / hotfix --ignore feature woul be practical.
i'll see if i can find some time for it next week, otherwise it shouldn't be too much effort if someone wants to do it before i do.
