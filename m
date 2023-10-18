From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] workflows/check-by-name: Improved mergeability check
Date: Wed, 18 Oct 2023 00:02:58 +0000
Message-ID: <261741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261741
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This fixes https://github.com/NixOS/nixpkgs/issues/256756 by using GitHub's [recommended way of determining whether a PR can be merged](https://docs.github.com/en/rest/guides/using-the-rest-api-to-interact-with-your-git-database?apiVersion=2022-11-28#checking-mergeability-of-pull-requests).

## Things done

- [x] Tested:
  - [x] A PR that's mergeable: https://github.com/tweag/nixpkgs/pull/75
  - [x] A PR that's has a merge conflict: https://github.com/tweag/nixpkgs/pull/76

---
GitHub: https://github.com/NixOS/nixpkgs/pull/261741
base-commit: a8840a945f9ea405928f67dcc52bfb3ff94c2b11
