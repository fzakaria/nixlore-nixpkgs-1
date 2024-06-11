From: "anpandey" <anpandey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nitter: consider switching to maintained fork
Date: Tue, 11 Jun 2024 15:45:48 +0000
Message-ID: <319094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319094
X-GitHub-Login: anpandey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Nitter's method of issuing guest accounts no longer works due to a change in X/Twitter (https://github.com/zedeus/nitter/issues/1200). It also hard-codes the authenticating account age to not be more than 30 days, meaning patches like https://github.com/zedeus/nitter/issues/983#issuecomment-1923046398 are necessary use older accounts.  This effectively makes an unpatched Nitter unusable.

Nitter hasn't seen a commit to its master branch in 8 months, so alternatives like https://github.com/PrivacyDevel/nitter have started to appear to address gaps in maintenance. It might be worth considering switching to a fork.

### Notify maintainers

@erdnaxe @infinidoge

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319094
