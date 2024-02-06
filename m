From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: 18.2.0 -> 18.2.1
Date: Tue, 06 Feb 2024 11:53:32 +0000
Message-ID: <281474.c1929360483@nixpkgs.nixlore.dev>
In-Reply-To: <281474@nixpkgs.nixlore.dev>
References: <281474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281474#issuecomment-1929360483
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg now succeeds on `aarch64-linux`: 

https://github.com/NixOS/nixpkgs/pull/281474/checks?check_run_id=21247371804

I upgraded a test cluster from 16.2.7 to 18.2.1 based on this commit, so this is good enough to merge now.



> By the way, I also see (racy) failures of ceph-mgr modules (also in prod, sadly) which seem related to the internal subinterpreter struggle, but worsened by pyo3 updates, but I've yet to see a complete test failure because of it. That may just be nondeterminism in the mgr module ordering though, I suppose.

@srhb Thanks for the info!

I hope Ceph fixes this issue.

Personally I enjoy that I saw the Ceph dashboard for the first time yesterday on my cluster on 18.2.1 :)
