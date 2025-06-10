From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/reviewers: actually ping maintainers when undrafting
Date: Tue, 10 Jun 2025 20:53:56 +0000
Message-ID: <415680.r2915011019@nixpkgs.nixlore.dev>
In-Reply-To: <415680@nixpkgs.nixlore.dev>
References: <415680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415680#pullrequestreview-2915011019
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Based on your (excellently detailed) description of the issue, the docs you linked, and also the [download-artifact docs](https://github.com/actions/download-artifact#download-artifacts-from-other-workflow-runs-or-repositories), the diff LGTM.

Strange that "unspecified" and "bash" would both call `bash` but with different arguments... Still, at least they've documented it!

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
