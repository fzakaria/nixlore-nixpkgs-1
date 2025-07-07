From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] maintainers/scripts/haskell: unify pkg set update into single commit
Date: Mon, 07 Jul 2025 14:19:16 +0000
Message-ID: <423221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423221
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package set update should be a single commit, so metadata/configuration and hackage-packages.nix is always consistent. While implementing this, I've made some smaller cleanups and added documentation, see the commits for details. The last commit in the PR is the result of running the new script.

- [ ] I want to make the commit message of `mark-broken.sh` wrap at <80 characters as well which I'll do in a separate PR.
- [x] I also would like to remove the `--do-commit` flag from `update-stackage.sh` and `update-hackage.sh` where it no longer makes sense. #425204

---
GitHub: https://github.com/NixOS/nixpkgs/pull/423221
base-commit: 1c393bb828b5616a0533423145174379106dee18
