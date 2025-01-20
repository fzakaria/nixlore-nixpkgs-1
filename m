From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github/labeler.yml: automatically add backport label for PRs touching `ci/`
Date: Mon, 20 Jan 2025 11:40:00 +0000
Message-ID: <374921.c2602195504@nixpkgs.nixlore.dev>
In-Reply-To: <374921@nixpkgs.nixlore.dev>
References: <374921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374921#issuecomment-2602195504
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how may i test this on my branch?

Since this uses `pull_request_target`, it will only trigger when it's on the main branch of a repo. So you'd need to:
- push this branch to the master branch of your fork
- create a PR in that fork to test it works

(it might also work if you just create a PR from another branch into this branch, without the master step. The PR needs to be in your fork. But I didn't test it that way, yet)
