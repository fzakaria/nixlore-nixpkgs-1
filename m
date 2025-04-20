From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/exwm: add option to specify Emacs package
Date: Sun, 20 Apr 2025 22:14:47 +0000
Message-ID: <399840.c2817363062@nixpkgs.nixlore.dev>
In-Reply-To: <399840@nixpkgs.nixlore.dev>
References: <399840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399840#issuecomment-2817363062
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd propose the rework laid out in [#99424 (comment)](https://github.com/NixOS/nixpkgs/issues/99424#issuecomment-876715731) instead.

I have read that suggestion before reviewing this PR and I totally agree with that suggestion.

> Make services.xserver.windowManager.exwm ensure that Exwm is in that closure

This probably results in a double-wrapper of Emacs which generally IMO should be avoided.  However, in this specific case, the double wrapping should have no issue.

---

Since this PR is an improvement of the current module, I think that suggestion should not block the merge of this PR.  After all, merging this does not prevent people from implementing that suggestion later.
