From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: k3s: update script is failing
Date: Tue, 30 Apr 2024 17:49:37 +0000
Message-ID: <308061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308061
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

k3s: update script is failing for 1.29.4+k3s1

> No auto update branch exists
> Old version 1.29.3+k3s1" not present in master derivation file with contents: [...]

### Steps To Reproduce

Logs:
* https://r.ryantm.com/log/k3s/2024-04-30.log
* https://r.ryantm.com/log/k3s_1_28/2024-04-27.log
* https://r.ryantm.com/log/k3s_1_27/2024-04-26.log

### Expected behavior
Bot should open a PR updating to 1.29.4+k3s1 successfully.

## Additional context
Works locally.

### Notify maintainers

@euank @yajo @Mic92

# When to close this PR

This PR should be closed once ryantm bot successfully suggest upgrade to K3s.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308061
