From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests/openssh: write a test for CVE-2025-32728
Date: Mon, 05 May 2025 05:57:48 +0000
Message-ID: <401589.c2849983584@nixpkgs.nixlore.dev>
In-Reply-To: <401589@nixpkgs.nixlore.dev>
References: <401589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401589#issuecomment-2849983584
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For clarification: we generally do not want to merge tests that don’t pass into a branch, for obvious reasons. (It makes no sense to merge into master (where they fail!) instead of -next, where they pass — especially because adding a test causes zero rebuilds.)
