From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-etcd: disable tests on aarch64
Date: Wed, 31 Jul 2024 16:56:16 +0000
Message-ID: <331082.r2210691490@nixpkgs.nixlore.dev>
In-Reply-To: <331082@nixpkgs.nixlore.dev>
References: <331082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331082#pullrequestreview-2210691490
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I’m very sorry about this. I don’t tend to think about potential platform differences when Python is involved, and am inattentive to partial ofborg results because of the Darwin builders being constantly clogged up, but in this case I should have at least done a run on the AArch64 community box. I will try to be more careful in future.

I wanted to check – do you know if this package mostly works on AArch64 despite the tests failing or is this just to get other builds unblocked?

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
