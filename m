From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] vscode-utils: allow `hash` to be used in mktplcRef
Date: Sun, 21 Apr 2024 09:10:04 +0000
Message-ID: <305291.r2013359323@nixpkgs.nixlore.dev>
In-Reply-To: <305291@nixpkgs.nixlore.dev>
References: <305291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305291#pullrequestreview-2013359323
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. With regards to 710ddf0ba9f0099822d904570c730a7b0337eb27, I just grepped for instances of `sha256 = "sha256-` and replaced the first word with `hash`, manually inspecting the results to make sure I wouldn't break anything. Given that I ended up replacing 100% of said instances, a recursive `sed -i` (or other find + replace all) will work just fine, if you want to do this.

Reviewed-by: deviant <deviant@users.noreply.github.com>
