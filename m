From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: enable structuredAttrs, modernize
Date: Sat, 12 Dec 2026 09:39:14 +0000
Message-ID: <600334.c7649293967@nixpkgs.nixlore.dev>
In-Reply-To: <600334@nixpkgs.nixlore.dev>
References: <600334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600334#issuecomment-7649293967
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM. FYI, you can also use the merge-base of staging and master to base your PR of for easier testing.

Since I aim for "no change" for these PRs I look at them in isolation: I make the change on master and only commit after testing (to a branch targeting staging) if all is well so in practice this workflow is quite smooth with minimal rebuilds in most cases.
