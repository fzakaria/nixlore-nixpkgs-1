From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.4.7 -> 2.4.8
Date: Sat, 07 Jun 2025 06:14:32 +0000
Message-ID: <407484.c2951933793@nixpkgs.nixlore.dev>
In-Reply-To: <407484@nixpkgs.nixlore.dev>
References: <407484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407484#issuecomment-2951933793
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can base your PRs to `staging` on `git merge-base master staging`, which lets them apply cleanly to `staging` but have no more rebuilds than `master`. The only issue is when you need to depend on an earlier `staging` change. In that case, you can base your PR on `staging`, but test it by cherry‐picking the change you require and your PR changes onto `master`. The only time you need to do a full bootstrap is when you’re doing or depending on changes that touch `stdenv`.

Hmm, patch failed, did I miss any freepg's patches?
https://github.com/MisileLab/nixpkgs-review-gha/actions/runs/15505029698/job/43658711505
