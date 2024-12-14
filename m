From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] GNOME updates 2024-12-07
Date: Sat, 14 Dec 2024 10:29:35 +0000
Message-ID: <362830.c2543046117@nixpkgs.nixlore.dev>
In-Reply-To: <362830@nixpkgs.nixlore.dev>
References: <362830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362830#issuecomment-2543046117
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-362830-to-release-24.11 origin/release-24.11
cd .worktree/backport-362830-to-release-24.11
git switch --create backport-362830-to-release-24.11
git cherry-pick -x cda1b025ec85d2009f1afc97c96e1d69695aa896 c7905a1531809709089e93bd06c990f3cb8260c6 82ad008e922ba02d18913d09d9b2b4e32667ce20 54d2aad3477c95864a648077bfd106bfbf675fa4 c913dfac7adaad3ab092c216688fd7f408accd67 e574b22c4f43f219fa078ffe31873e7a327b29f1 e4e7c17dd8b1d760de12a65768136741fb862ddc c2b9cd8edd26fd74cadd5a4168854227ad789937 343e3df19515b6d4b5fb3914639794402bbf3044 d211ba708b1a6f9bf6b1fd3e50c411afb7609e73 aee56a2a55102f8857fce633cd7a27a93fc40a86 342485223dbabf507d8da4fbe9fe6b4ae749e652 45961f32d77f0ca8a47906c23b9042863d893b3c 2ba447b765b43659b68cd694becd5cda7214d318 4d4cf60c9f5aeb4a9f643b5ff4108bebfaa4bf04
```
