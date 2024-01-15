From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: 2.55.0 -> 2.56.0
Date: Mon, 15 Jan 2024 18:44:37 +0000
Message-ID: <281183.c1892638314@nixpkgs.nixlore.dev>
In-Reply-To: <281183@nixpkgs.nixlore.dev>
References: <281183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281183#issuecomment-1892638314
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm aware of these test issue however I haven't managed to find the root cause yet, reverting both PRs you mentioned allow the test to pass ? I'll try that in order to check.

Test failure seems to be caused by the update.
I'v reverted the PRs on master: builds
I'v cherry-picked the update commit on top: test failure
