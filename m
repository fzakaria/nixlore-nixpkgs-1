From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cassandra: fix cqlsh not working
Date: Mon, 16 Sep 2024 11:09:53 +0000
Message-ID: <335084.c2352620504@nixpkgs.nixlore.dev>
In-Reply-To: <335084@nixpkgs.nixlore.dev>
References: <335084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335084#issuecomment-2352620504
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
cass0 #   File "/nix/store/grpf08xd5jkb76zd6vqxzzdcacpqkqvg-cassandra-4.1.2/bin/.cqlsh.py-wrapped", line 135, in <module>
cass0 #     from cassandra.cluster import Cluster
cass0 #   File "/nix/store/grpf08xd5jkb76zd6vqxzzdcacpqkqvg-cassandra-4.1.2/bin/../lib/cassandra-driver-internal-only-3.25.0.zip/cassandra-driver-3.25.0/cassandra/cluster.py", line 33, in <module>
cass0 # ModuleNotFoundError: No module named 'six.moves'
cass0: output: 
Test "Can connect via cqlsh" failed with error: "command `echo 'show version;' | cqlsh cass0` failed (exit code 1)"
```
See ofborg. Incompatible `six` version?
