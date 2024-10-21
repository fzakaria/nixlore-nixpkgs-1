From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_README.md:_mention_that_=E2=86=92_can_be_used_t?= =?utf-8?q?o_signal_version_upgrades?=
Date: Mon, 21 Oct 2024 14:16:36 +0000
Message-ID: <350064.c2426817847@nixpkgs.nixlore.dev>
In-Reply-To: <350064@nixpkgs.nixlore.dev>
References: <350064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350064#issuecomment-2426817847
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think adding additional characters to this section is a little silly. Would we want to accept other random unicode arrows like `⇾`, `⇨`, `⇰`, `⇒`, `⇢`, `↠`, or `↦`? I don't think so.

> if we do it needs fixing anyway.

😅 Funnily enough I do actually have a little tool (https://github.com/uncenter/nixpkgs-using) I made that categorizes PRs to Nixpkgs as updates or not based on `->`, as I'm not sure how else to detect it (there aren't labels or anything that always signify updates).
