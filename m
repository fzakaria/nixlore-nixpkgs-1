From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] test-driver: Implement debugging breakpoint hooks
Date: Fri, 04 Jul 2025 15:32:17 +0000
Message-ID: <422066.r2987670598@nixpkgs.nixlore.dev>
In-Reply-To: <422066@nixpkgs.nixlore.dev>
References: <422066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422066#pullrequestreview-2987670598
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* Please use the standard GitHub way to attribute things in commits (i.e. a `Co-authored-by:` line in the commit).
* This is also missing the docs I wrote in https://github.com/NixOS/nixpkgs/pull/392117
* @mweinelt asked me to wait a bit with this: each change to the testdriver (and there were at least two in this week) costs a rebuild of all tests (including expensive ones like installers) meaning additional stress on the build infra. So it makes sense to wait with this for a few more days I guess.
