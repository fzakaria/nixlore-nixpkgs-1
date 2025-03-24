From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] phpPackages.php-cs-fixer: 3.70.1 -> 3.73.1
Date: Mon, 24 Mar 2025 21:35:38 +0000
Message-ID: <392813.c2749455196@nixpkgs.nixlore.dev>
In-Reply-To: <392813@nixpkgs.nixlore.dev>
References: <392813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392813#issuecomment-2749455196
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-392813-to-release-24.11 origin/release-24.11
cd .worktree/backport-392813-to-release-24.11
git switch --create backport-392813-to-release-24.11
git cherry-pick -x 9c5fd48c7c4aaf5893fd9bbbcfb197acc5a71756 711d454a1e072478111100281e2599ce2bdbe11a 0f1b0ebc775d4144f6c5c7e6b3903b31dfb8cb2c 5f2387195a080c9e61be5ce1a43fbdc9fc7e4703 cfe3fd43e0954e8b294ac682cb80daf71eec5f1e b10c0679ef60993464d53ea81bdc155c09ee0859 720d9347d8c3f9c978a44d257d6bcf9d66c02d69 03f06cc81d58e4d6324d08c92cfff81073b9c8db 7ec7f1dad7f1f25d50c792f0e38a58fb1bfe938f f8a5b6393a6cb0673fe4a4cfeb163a5128f7ea6d
```
