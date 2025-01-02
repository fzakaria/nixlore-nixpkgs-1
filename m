From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eval/tag: remove pull request author from reviewer list
Date: Thu, 02 Jan 2025 21:15:53 +0000
Message-ID: <370186.r2528224105@nixpkgs.nixlore.dev>
In-Reply-To: <370186@nixpkgs.nixlore.dev>
References: <370186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370186#pullrequestreview-2528224105
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I ran the full jq (maintainers -> reviewers) command locally. Works.

Assuming that `${{ github.event.pull_request.user.login }}` returns the correct value, which it should according to research, this should work in CI as well.

LGTM!

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
