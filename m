From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: 18.2.0 -> 18.2.1
Date: Tue, 06 Feb 2024 09:30:18 +0000
Message-ID: <281474.c1929110253@nixpkgs.nixlore.dev>
In-Reply-To: <281474@nixpkgs.nixlore.dev>
References: <281474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281474#issuecomment-1929110253
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, I also see (racy) failures of ceph-mgr modules (also in prod, sadly) which seem related to the internal subinterpreter struggle, but worsened by pyo3 updates, but I've yet to see a complete test failure because of it. That may just be nondeterminism in the mgr module ordering though, I suppose.
