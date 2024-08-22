From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.30.2 -> 1.31.0
Date: Thu, 22 Aug 2024 14:29:26 +0000
Message-ID: <334417.r2254697415@nixpkgs.nixlore.dev>
In-Reply-To: <334417@nixpkgs.nixlore.dev>
References: <334417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334417#pullrequestreview-2254697415
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe the most pragmatic approach right now is too just remove the AppArmor gate from the test, to unblock this PR.

I don't think deleting tests to unblock PRs is something I can sign off on, so I just updates the features to ones introduced in `1.31`, should suffice for a while
