From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: valkey
Date: Wed, 26 Mar 2025 07:36:59 +0000
Message-ID: <387010.c2753477795@nixpkgs.nixlore.dev>
In-Reply-To: <387010@nixpkgs.nixlore.dev>
References: <387010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387010#issuecomment-2753477795
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build still fails for me

```
[122/123 done]: integration/replication-psync (330 seconds)
[TIMEOUT]: clients state report follows.
sock4df500 => (IN PROGRESS) slave buffer are counted correctly
Killing still running Valkey server 10191
Killing still running Valkey server 10218
Killing still running Valkey server 35837

                   The End

Execution time of different units:
  0 seconds - unit/printver
  1 seconds - unit/pubsub
  1 seconds - unit/lazyfree
  1 seconds - unit/slowlog
  2 seconds - unit/keyspace
  0 seconds - unit/violations
  2 seconds - unit/tracking
  6 seconds - unit/memefficiency
  9 seconds - unit/client-eviction
  3 seconds - unit/acl
  5 seconds - unit/bitops
  1 seconds - unit/shutdown
  6 seconds - unit/querybuf
[...]
  41 seconds - integration/replication-4
  160 seconds - integration/replication
  264 seconds - unit/cluster/slot-stats
  215 seconds - integration/dual-channel-replication
  330 seconds - integration/replication-psync

!!! WARNING The following tests failed:

*** [err]: Steady state after dual channel sync in tests/integration/dual-channel-replication.tcl
Can't set new keys
*** [TIMEOUT]: clients state report follows.
Cleanup: may take some time... OK
```
