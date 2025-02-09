From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Sun, 09 Feb 2025 14:35:17 +0000
Message-ID: <370750.c2646331088@nixpkgs.nixlore.dev>
In-Reply-To: <370750@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#issuecomment-2646331088
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The value of the hook is to catch bad symlinks that are created by our packaging.

But if the response to it finding a bad symlink is to disable the check (if we agree that's preferable to blindly deleting files in $out without a build time check/connection to the underlying setup hook), then the hook doesn't provide much value.

Anyway, PRs that break a lot of packages should be reverted, right?
