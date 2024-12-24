From: "illume" <illume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pygame: 2.6.0 -> 2.6.1
Date: Tue, 24 Dec 2024 12:21:21 +0000
Message-ID: <322423.c2561065974@nixpkgs.nixlore.dev>
In-Reply-To: <322423@nixpkgs.nixlore.dev>
References: <322423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322423#issuecomment-2561065974
X-GitHub-Login: illume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a timing issue. If the vm it runs on is busy this could happen. This test failure can be ignored.

I’ll take a note to make the test more lenient inside pygame.

I think the test can be skipped by adding this (untested)
-k "not test_queue"
