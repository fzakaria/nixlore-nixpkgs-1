From: "jceb" <jceb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sope: add missing libpq.so dependency
Date: Wed, 23 Jul 2025 09:24:10 +0000
Message-ID: <424804.r3046485748@nixpkgs.nixlore.dev>
In-Reply-To: <424804@nixpkgs.nixlore.dev>
References: <424804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424804#pullrequestreview-3046485748
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is related to #408785. We need to add `libpq.pg_config` as dependency due to a change in NixOS 25.05 and unstable. I fixed the issue as part of #427687.

This PR can be closed.
