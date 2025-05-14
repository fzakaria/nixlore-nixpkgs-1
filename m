From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Wed, 14 May 2025 21:13:41 +0000
Message-ID: <406825.c2881595379@nixpkgs.nixlore.dev>
In-Reply-To: <406825@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2881595379
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why GHA is suddenly running the action from my branch. It wasn't doing so earlier when I switched eval to use release checks, but now it's grabbing the new process job from my branch, causing it to fail, Anyone know why, given it's listed as `pull_request` for `.github/workflows/eval.yml`, and this PR has always touched that; why did it just start now?
