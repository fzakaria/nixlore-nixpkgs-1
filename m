From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/pr: don't run Reviewers/request when the PR is a draft
Date: Sun, 06 Jul 2025 14:15:05 +0000
Message-ID: <422941.r2991353483@nixpkgs.nixlore.dev>
In-Reply-To: <422941@nixpkgs.nixlore.dev>
References: <422941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422941#pullrequestreview-2991353483
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Blocking, because **if** this is done at all, it can absolutely not be done for `pull_request` events, because of the coverage issue mentioned earlier.
