From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.hkdf: drop
Date: Fri, 11 Oct 2024 17:52:56 +0000
Message-ID: <330769.c2407881297@nixpkgs.nixlore.dev>
In-Reply-To: <330769@nixpkgs.nixlore.dev>
References: <330769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330769#issuecomment-2407881297
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed an update, this doesn't evaluate nicely because there's tahoe-lafs build failures, but the exact same check error counts (`(skips=14, expectedFailures=1, failures=41, errors=4342, successes=724)`) appear by building from the master branch, so I know that this PR does not change that. Should probably investigate fixing or marking that package as broken.
