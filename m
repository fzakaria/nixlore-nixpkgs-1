From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] apple-sdk_15: 15.0 -> 15.2; darwin.*: source release updates
Date: Thu, 13 Feb 2025 18:16:30 +0000
Message-ID: <381343.c2657391322@nixpkgs.nixlore.dev>
In-Reply-To: <381343@nixpkgs.nixlore.dev>
References: <381343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381343#issuecomment-2657391322
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-381343-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-381343-to-staging-24.11
git switch --create backport-381343-to-staging-24.11
git cherry-pick -x 8f6d2b14efe41b6bbed6be180d4487ace1c84bb5 e8ad14c5a2c745eadfa5add729d11846ec96f3a3 d5a73874afb7378343d7d1bf82af542d826518c2 072f8e0c4d366343ae3baf7eba9bedd2b90b2731 bea823e65c4b98254963933b51115a0035e94385 c7377d3a15c000f81e96ba9d109ebbe5077e922a 51e7288bd3ac6c1969e4c6760f89ed9ffdb12c8c 5e0bf4044651ac8d3ebf663667651e4a761a7ada f51133dded7ff55a3bf30dabe63531ae8f37d10d 1db08b9f1e751417352baf3a559d039aca7298cd dab00cce78f9f4d5a8d5b497b301d5169f455a72 b9dd1e6d908ec4b2882e06430201ae78aa7ac159 100b5483295cf093358186b43080c4b0dc380591 a736ddeaec75f4a3f26d4d7b79bdb64f878d4074
```
