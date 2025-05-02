From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/labels: skip for staging-next / haskell-updates / python-updates
Date: Fri, 02 May 2025 17:29:23 +0000
Message-ID: <402332.c2847740824@nixpkgs.nixlore.dev>
In-Reply-To: <402332@nixpkgs.nixlore.dev>
References: <402332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402332#issuecomment-2847740824
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made some changes to keep the haskell/python topic labels for those branches. I also propose to add the following entirely new labels:
- "4.workflow: backport" can be used to filter everything targeting the stable branches, both release-XX.YY or staging-XX.YY.
- "4.workflow: package set updates" can be used to filter the haskell/python package set PRs. Can be combined with "6.topic: haskell" or "6.topic: python".
- "4.workflow: staging" can be used to filter for all staging-next PRs, both to master and release branches.

Feedback welcome!
