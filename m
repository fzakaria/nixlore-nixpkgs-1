From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cc-wrapper: revert speculative commentary
Date: Sat, 20 Jan 2024 03:24:29 +0000
Message-ID: <282210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282210
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This commit deletes speculative comments which were self-merged with no approvals in PR #275947.

- If you think that "The above 'fix' may be incorrect" the correct response is to submit a PR which removes the 'fix' and get it reviewed.
- Likewise, if you think that "For clang it's not necessary" you should submit a PR which wraps it in `if !isClang`.

`cc-wrapper` is full of too much junk as it is, let's not make things worse.

See also:

- https://github.com/NixOS/nixpkgs/pull/282220

---
GitHub: https://github.com/NixOS/nixpkgs/pull/282210
base-commit: 34866d603cb9908a82c18cf1d2c1dc708e26dde7
