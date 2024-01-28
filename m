From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi: fix mDNS name resolution
Date: Sun, 28 Jan 2024 14:04:51 +0000
Message-ID: <281819.c1913607914@nixpkgs.nixlore.dev>
In-Reply-To: <281819@nixpkgs.nixlore.dev>
References: <281819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281819#issuecomment-1913607914
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system it resolves to correct ipv4 address (not 127.0.0.1):

```
$ ping htpc.local
PING htpc.local (192.168.4.89) 56(84) bytes of data.
64 bytes from htpc.local (192.168.4.89): icmp_seq=1 ttl=64 time=2.99 ms
64 bytes from htpc.local (192.168.4.89): icmp_seq=2 ttl=64 time=2.20 ms
64 bytes from htpc.local (192.168.4.89): icmp_seq=3 ttl=64 time=3.64 ms
...
```
