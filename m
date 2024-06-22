From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 2.9.0 -> 2.10.1, python3Packages.django-soft-delete: init at 1.0.13
Date: Sat, 22 Jun 2024 09:40:45 +0000
Message-ID: <321072.c2183961742@nixpkgs.nixlore.dev>
In-Reply-To: <321072@nixpkgs.nixlore.dev>
References: <321072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321072#issuecomment-2183961742
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-321072-to-release-24.05 origin/release-24.05
cd .worktree/backport-321072-to-release-24.05
git switch --create backport-321072-to-release-24.05
git cherry-pick -x 0bffe0f435420ec4e14e8bc6065beac6f31be734 56ad583131f72664c696e56a5acf0a23673f342c
```
