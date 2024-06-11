From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] build-support/php: init new builder `php.buildComposerWithPlugin`, refactor `php.packages.composer`, etc
Date: Tue, 11 Jun 2024 05:55:24 +0000
Message-ID: <312231.c2159854095@nixpkgs.nixlore.dev>
In-Reply-To: <312231@nixpkgs.nixlore.dev>
References: <312231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312231#issuecomment-2159854095
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-312231-to-release-23.11 origin/release-23.11
cd .worktree/backport-312231-to-release-23.11
git switch --create backport-312231-to-release-23.11
git cherry-pick -x b258b44a5d0f2c68838eb631fd142f6ac7513d1e bd92bef332afec55f2871c21a875e5d3c0fbe6d4 d503bc4f4a20f137a253d4575e2d32ab7c013f8d 6bad2e219e75bac3e5b3f3959c07cb20894b5d51 450e9396fd52fe309f4e7ba42a3eecea316f3091 c99246f169aa2ae68a483a86d733a7645ad44089
```
