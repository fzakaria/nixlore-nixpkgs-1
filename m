From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gst_all_1.*,python3Packages.gst-python: 1.22.8 -> 1.22.9
Date: Fri, 16 Feb 2024 12:52:35 +0000
Message-ID: <287803.c1948336986@nixpkgs.nixlore.dev>
In-Reply-To: <287803@nixpkgs.nixlore.dev>
References: <287803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287803#issuecomment-1948336986
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-23.11
git worktree add -d .worktree/backport-287803-to-staging-23.11 origin/staging-23.11
cd .worktree/backport-287803-to-staging-23.11
git switch --create backport-287803-to-staging-23.11
git cherry-pick -x 0436c773c0bd9f7c1190f141c9ba7f25863d7ff6 3739b93af4a1270d954e439d5916237138e87943 b0d9fc36ac41405c1bcb6d2fc787aff4db68c8b0 046390b62d272f3a0d20918fcb26d24049de7cdb 02e015aa9a43bafec525249f6f3febd2bce8683c e6617f5a43f524f4a824b6b9bf8767c097380e72 2851f2a08723065354cb3523747c6461b7d8981c 4f48afd8efdc916a1a6c668f4daf923c2ac2e688 cbcbdf3db0141593d76c5206247dd156a87f9bdf 22c5f5db41afbb3c225f62ee2fd5a0218f734092 68d6e6001246b4fdc1827b9560fc653858e1c56d
```
