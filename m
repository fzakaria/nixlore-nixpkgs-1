From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighttpd: 1.4.76 -> 1.4.77
Date: Fri, 10 Jan 2025 14:11:33 +0000
Message-ID: <372639.r2542538822@nixpkgs.nixlore.dev>
In-Reply-To: <372639@nixpkgs.nixlore.dev>
References: <372639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372639#pullrequestreview-2542538822
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* `nix-build -A lighttpd.tests` pass.
* https://www.lighttpd.net/2025/1/10/1.4.77/ suggests to packagers to check `doc/config/...` handling, and we're good.

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
