From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clickhouse: 24.3.7.30 -> 25.3.3.42
Date: Fri, 16 May 2025 01:29:11 +0000
Message-ID: <401723.c2885402982@nixpkgs.nixlore.dev>
In-Reply-To: <401723@nixpkgs.nixlore.dev>
References: <401723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401723#issuecomment-2885402982
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My interpretation of "breaking changes" for the release is changes that break other packages. If nixpkgs-review is happy and any passthru.tests pass, there's nothing "broken" about it.

What was meant by breaking is a change in the program that breaks the user's current workflow, not that the package is broken. The tests will not reflect a breaking change because they do not cover every possible use case/workflow.
