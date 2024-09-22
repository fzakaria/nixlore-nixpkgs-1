From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.rx: update disable test reason
Date: Sun, 22 Sep 2024 14:44:50 +0000
Message-ID: <336219.r2320869207@nixpkgs.nixlore.dev>
In-Reply-To: <336219@nixpkgs.nixlore.dev>
References: <336219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336219#pullrequestreview-2320869207
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It would be good to test this but the tests were already disabled for being flaky before and this migrates to `pyproject` without making anything worse. LGTM.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
