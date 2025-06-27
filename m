From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: Add patch to fix CVE-2025-52555
Date: Fri, 27 Jun 2025 00:55:28 +0000
Message-ID: <420380.c3010932702@nixpkgs.nixlore.dev>
In-Reply-To: <420380@nixpkgs.nixlore.dev>
References: <420380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420380#issuecomment-3010932702
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 correct me on that please, but I don't think we currently cover CephFS in the tests (IIRC it barely even touches RADOS)? Do we want such a test? If so, you could create an issue (and tag me in it) to at least keep track of it, maybe I could get around to writing one that really covers a full setup including RADOS, CephFS (including FUSE), RBD, and maybe S3, maybe even sometime this year. At least for me it'd be a long-term goal to get to that level of coverage.
