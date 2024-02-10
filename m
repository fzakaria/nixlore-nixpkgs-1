From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-23.11] python3Packages.gevent: Cherry-pick fixes to events.py for Python < 3.10
Date: Sat, 10 Feb 2024 07:45:12 +0000
Message-ID: <287553.c1936918826@nixpkgs.nixlore.dev>
In-Reply-To: <287553@nixpkgs.nixlore.dev>
References: <287553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287553#issuecomment-1936918826
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, we prefer "git cherry-pick -x COMMIT_FROM_MASTER" over manually cherry picking. Can you try that?
