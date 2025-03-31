From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Mon, 31 Mar 2025 18:53:22 +0000
Message-ID: <393359.c2767120782@nixpkgs.nixlore.dev>
In-Reply-To: <393359@nixpkgs.nixlore.dev>
References: <393359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393359#issuecomment-2767120782
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually we're making a 2.28 early for this purpose. 2.28 will be the same as 2.27 *except* that the headers will be cleaned up in a few ways (an API breakage that is big, but shallow), which should greatly aid downstream projects using Nix libraries. In particular, `2.28-maintainence` is branched from `2.27-maintainence` *not* `master`, as we normally do.

In terms of risk of unforeseen conflicts, this should *not* be thought of as "rushing a 2.28 release", but instead "doing some cleanups that we wish we could just backport to 2.27", just as we backport bug-fixes to release branches all the time.
