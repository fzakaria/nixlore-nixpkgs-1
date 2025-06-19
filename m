From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.17.1 -> 0.20.2; refactor
Date: Thu, 19 Jun 2025 03:04:39 +0000
Message-ID: <417968.r2941358468@nixpkgs.nixlore.dev>
In-Reply-To: <417968@nixpkgs.nixlore.dev>
References: <417968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417968#pullrequestreview-2941358468
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

**required changes**:
- fix formatting
- "combine" commits into one, with the message `pyrefly: 0.17.1 -> 0.20.2 refactor` (see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions)
- use `env` for environment variable
- comment to clarify use of `RUSTC_BOOTSTRAP`
  - it's also a soft reminder that this is a temporary fix until upstream can remove usage of unstable features: https://github.com/facebook/pyrefly/issues/374
  - maybe add a `TODO: remove after facebook/pyrefly#374 is resolved`
---
**minor nitpicks**:
- use more whitespace to separate parts
- make `passthru.updateScript` single line
