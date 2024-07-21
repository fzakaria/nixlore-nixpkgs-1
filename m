From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: trivialBuild should retire in favor of melpaBuild
Date: Sun, 21 Jul 2024 14:36:17 +0000
Message-ID: <278925.c2241632597@nixpkgs.nixlore.dev>
In-Reply-To: <278925@nixpkgs.nixlore.dev>
References: <278925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278925#issuecomment-2241632597
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another thing to be seen is the auto-update scripts.

Since `trivialBuild` works well in that use case (autolaoding is not used by `update-melpa.el`) and users is unlikely to look at that file, it's fine to not change it to `melpaBuild`.

---

I am working on the last piece of this issue, i.e., writing doc for these builders.

UPDATE: I block my doc work on https://github.com/NixOS/nixpkgs/pull/330589.  This is just a personal choice.  If you want to write doc for the current builders, please feel free to do so.
