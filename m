From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coredns: 1.11.3 -> 1.12.0, fix external plugin issue
Date: Fri, 17 Jan 2025 01:47:24 +0000
Message-ID: <359426.c2597262807@nixpkgs.nixlore.dev>
In-Reply-To: <359426@nixpkgs.nixlore.dev>
References: <359426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359426#issuecomment-2597262807
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos tests pass, but aarch64-darwin breaks

```
coredns-aarch64-darwin> Running phase: checkPhase
coredns-aarch64-darwin> ok      github.com/coredns/coredns/core/dnsserver       0.491s
coredns-aarch64-darwin> ok      github.com/coredns/coredns/plugin       0.193s
coredns-aarch64-darwin> ok      github.com/coredns/coredns/plugin/acl   0.252s
coredns-aarch64-darwin> ok      github.com/coredns/coredns/plugin/any   0.239s
coredns-aarch64-darwin> ok      github.com/coredns/coredns/plugin/auto  0.250s
coredns-aarch64-darwin> ok      github.com/coredns/coredns/plugin/autopath      0.252s
coredns-aarch64-darwin> ok      github.com/coredns/coredns/plugin/azure 0.256s
coredns-aarch64-darwin> --- FAIL: TestSetup (0.00s)
coredns-aarch64-darwin>     setup_test.go:38: Test 6 : expected the config's ListenHosts size to be 3, was 4
coredns-aarch64-darwin>     setup_test.go:38: Test 7 : expected the config's ListenHosts size to be 1, was 2
coredns-aarch64-darwin> FAIL
coredns-aarch64-darwin> FAIL    github.com/coredns/coredns/plugin/bind  0.242s
coredns-aarch64-darwin> FAIL
```
Any ideas?
