From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rasdaemon: 0.8.0 -> 0.8.2
Date: Fri, 28 Feb 2025 09:55:55 +0000
Message-ID: <369375.c2690218868@nixpkgs.nixlore.dev>
In-Reply-To: <369375@nixpkgs.nixlore.dev>
References: <369375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369375#issuecomment-2690218868
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest run of `nixosTests.rasdaemon` (successful, but there's a 240s delay):

```
(finished: run the VM test script, in 267.35 seconds)
test script finished in 267.35s
cleanup
kill vlan (pid 9)
(finished: cleanup, in 0.00 seconds)
/nix/store/498kcyfzwvnw55723af92yr0jj9bvspi-vm-test-run-rasdaemon
```
