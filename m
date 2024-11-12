From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_23: 23.1.0 -> 23.2.0
Date: Tue, 12 Nov 2024 19:58:25 +0000
Message-ID: <355273.r2430572663@nixpkgs.nixlore.dev>
In-Reply-To: <355273@nixpkgs.nixlore.dev>
References: <355273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355273#pullrequestreview-2430572663
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There's at least one obsolete patch:

```
nodejs> applying patch /nix/store/6dzrdls3was8cz3a5fk6qiyv0w5zzgr5-dcbc5fbe65b068a90c3d0970155d3a68774caa38.patch?full_index=1
nodejs> patching file lib/dgram.js
nodejs> patching file src/udp_wrap.cc
nodejs> patching file test/common/udp.js
nodejs> patching file test/parallel/test-child-process-dgram-reuseport.js
nodejs> Reversed (or previously applied) patch detected!  Assume -R? [n] 
nodejs> Apply anyway? [n] 
nodejs> Skipping patch.
nodejs> 1 out of 1 hunk ignored -- saving rejects to file test/parallel/test-child-process-dgram-reuseport.js.rej
nodejs> patching file test/parallel/test-cluster-dgram-reuseport.js
nodejs> Reversed (or previously applied) patch detected!  Assume -R? [n] 
nodejs> Apply anyway? [n] 
nodejs> Skipping patch.
nodejs> 1 out of 1 hunk ignored -- saving rejects to file test/parallel/test-cluster-dgram-reuseport.js.rej
nodejs> patching file test/parallel/test-dgram-reuseport.js
nodejs> Reversed (or previously applied) patch detected!  Assume -R? [n] 
nodejs> Apply anyway? [n] 
nodejs> Skipping patch.
nodejs> 1 out of 1 hunk ignored -- saving rejects to file test/parallel/test-dgram-reuseport.js.rej
```
