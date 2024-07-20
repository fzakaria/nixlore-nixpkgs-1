From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] libmicrohttpd: init at 1.0.1
Date: Sat, 20 Jul 2024 10:14:22 +0000
Message-ID: <328364.c2241073460@nixpkgs.nixlore.dev>
In-Reply-To: <328364@nixpkgs.nixlore.dev>
References: <328364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328364#issuecomment-2241073460
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ugh, that's not good. @panicgh: Please keep "pkg: init at ..." commits side effect free. The version bump should be a separate commit.

Sorry, my bad. I used "init" since the PR introduced a new pkg and bumped it for unstable. I cannot edit the PR title, since it was created automatically. The original PR was created months ago, before the 24.05 branch-off and would have naturally made v1.0.1 the default also in stable if merged in time. I added the automatic backport label after the branch-off when 24.05 was still fresh and the bump may still have been acceptable. I will separate the commits next time should a similar situation arise.
