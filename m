From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] freebsd: various improvements and new packages
Date: Mon, 17 Jun 2024 03:16:58 +0000
Message-ID: <315176.c2172098106@nixpkgs.nixlore.dev>
In-Reply-To: <315176@nixpkgs.nixlore.dev>
References: <315176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315176#issuecomment-2172098106
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-315176-to-release-24.05 origin/release-24.05
cd .worktree/backport-315176-to-release-24.05
git switch --create backport-315176-to-release-24.05
git cherry-pick -x bcaca23529cd7d51dc432ca661076a54036e1143 295c645d807e4754b7d1f89ffdb65263cae9f042 2785d4f4aea77ac220eb329bc7c028f9819e9bff ba5f1b4400d3180563fc0822bb529eaf3239875c 61202561d92cf1cd74532fcbd8b9d6662c5bc57b d78f853f7e3bf84924d54c0280f4bca2e0665d57 95fa436fbe232a7da493775eeef9a794d249de15 d792ea2d412b9229bbb265d08e3b07a669d696d2 98587064a0d688f9fbfc4437571734b77dde6601 a753d385dad0a3603ac9ddb378da1727bad9ebe3 ae993bd1e345cf4bb822bda3fce12f688cd523c4 78536028670181b6e1c78b6bbbb50724dcd7cd02 892f600edd9608ee277cf8c5cb4bf31f1a677a3e ce0a5ce3400e952c9e400a5785dd9539dba1c2d2 2c41534d75174f30e770ac58363242cce9cfaeef fe0a405397cf84861b4b866f40142f3a2c362b54 2bf350788ce698b1f9bd8c73bb74a53bfbce65b9 1bc374d91d74d0f0a4736196998ed2f280c3457b 8d5db1db1619a5b0963a3abb49600ff71ee96405 41c2bba81ec7c3c03b5841ad8c981b6f98a261be ae7c4ca17ff8afe9a8bc771cb68d78e6186295a5
```
