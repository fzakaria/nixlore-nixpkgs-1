From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-23.11] dnsmasq: 2.89 -> 2.90
Date: Sun, 18 Feb 2024 17:47:34 +0000
Message-ID: <288796.c1951396847@nixpkgs.nixlore.dev>
In-Reply-To: <288796@nixpkgs.nixlore.dev>
References: <288796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288796#issuecomment-1951396847
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually holup, just noticed that `nixosTests.prometheus-exporters.dnsmasq` was previously passing before this. Now it's failing for me.

```
dnsmasq: must succeed: curl -sSf http://localhost:9153/metrics | grep 'dnsmasq_leases 0'
dnsmasq # curl: (22) The requested URL returned error: 500
```
