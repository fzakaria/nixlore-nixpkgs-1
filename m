From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] {alttpr-opentracker,am2rlauncher,avalonia-ilspy,clr-loader,dafny,formula,ilspycmd,inklecate,knossosnet}: update from .NET 6/7 to .NET 8
Date: Sat, 04 Jan 2025 00:47:21 +0000
Message-ID: <366067.c2569970094@nixpkgs.nixlore.dev>
In-Reply-To: <366067@nixpkgs.nixlore.dev>
References: <366067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366067#issuecomment-2569970094
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-366067-to-release-24.11 origin/release-24.11
cd .worktree/backport-366067-to-release-24.11
git switch --create backport-366067-to-release-24.11
git cherry-pick -x f93800ab5ba323dd978eb31f1faff747b8c87c29 aa268be09ae057fffc4a6cbcada68c6865ede8f0 0506ebefc19364bbc1501ea688d300859dfd1147 9255bc2d41bcde82eac88d866fd3d4a504422955 4d1c3d85347cc703cf4e21fa5238f86114684842 59d969cf96b389c2e97c4894836590d8042ace6a 9429734a01f51a590db7fd90e615d551540956a9 1d9621816f3b921de17eb0f4de3a29e9832133b7 2a05f934fcdd6b0269ccfea0efda55e59c4ca634 c9e58193d87d9a5a3571febc30f53689f4f69940 6cd4d4a971ef131d1a436b858eb12fee25c04b67 38a5cfb2fbeca92a7ad46e7f7d119f1ed58440b7 7bf295f2f8446944d8cb92f7ac41d343113e1523 ea961ad641d1e11147628359b2971faf9311d1df
```
