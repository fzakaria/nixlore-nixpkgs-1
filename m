From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] sudo: 1.9.17 -> 1.9.17p1
Date: Tue, 01 Jul 2025 15:50:00 +0000
Message-ID: <421526.c3024596385@nixpkgs.nixlore.dev>
In-Reply-To: <421526@nixpkgs.nixlore.dev>
References: <421526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421526#issuecomment-3024596385
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).
> * Even as a non-committer, if you find that it is not acceptable, leave a comment.

As a non-committer, I’ll say that this PR fixes CVE-2025-32463 in sudo, so I’d love to see it merged to secure my NixOS 25.05 systems :)
