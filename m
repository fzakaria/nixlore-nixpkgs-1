From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] ceph: 19.2.1 -> 19.2.2
Date: Mon, 14 Apr 2025 11:20:52 +0000
Message-ID: <398540.r2764005874@nixpkgs.nixlore.dev>
In-Reply-To: <398540@nixpkgs.nixlore.dev>
References: <398540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398540#pullrequestreview-2764005874
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This has already been tested for 24.11 in #397849 and has been running in prod for a few days.
Given that it fixes a bug that can trigger data loss in certain circumstances I think the backport is warranted.

Reviewed-by: benaryorg <benaryorg@users.noreply.github.com>
