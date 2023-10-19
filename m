From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/28] `nixpkgs-check-by-name`: Intermediate error representation refactor
Date: Thu, 19 Oct 2023 01:05:55 +0000
Message-ID: <261939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261939
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This is motivated by https://github.com/NixOS/nixpkgs/issues/256788#issuecomment-1762216902, which would be hard to implement in the current code base. Also this just makes things nicer.

This will be essentially a rewrite of the tool, but without any functional changes, I won't touch the test suite.

The commits are kept fairly small and are decently reviewable. Not crucial for anybody to take a super close look though, the tests pass for each commit.

Thought: This should really live in a separate repository..

Ping the other members of the NAT for review: @roberth, @Ericson2314, @tomberek, @DavHau, @aakropotkin, @phaer

This work is sponsored by [Antithesis](https://antithesis.com/) :sparkles:

## Things done

- [x] Ran tests successfully
- [x] Documented code
- [x] Built `nix-build -A tests.nixpkgs-check-by-name` successfully on `x86_64-linux`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/261939
base-commit: 477f6119fd06e347bbee79ada1abfe7e3653de53
