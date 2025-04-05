From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goarista: init at 0-unstable-2025-03-24
Date: Sat, 05 Apr 2025 21:35:34 +0000
Message-ID: <396427.c2781102540@nixpkgs.nixlore.dev>
In-Reply-To: <396427@nixpkgs.nixlore.dev>
References: <396427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396427#issuecomment-2781102540
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > Running phase: checkPhase
       > ok      github.com/aristanetworks/goarista/areflect     0.218s
       > ok      github.com/aristanetworks/goarista/cmd/json2test        0.195s
       > ok      github.com/aristanetworks/goarista/cmd/ocprometheus     0.314s
       > ok      github.com/aristanetworks/goarista/cmd/octsdb   0.285s
       > ok      github.com/aristanetworks/goarista/cmd/test2influxdb    0.237s
       > panic: runtime error: invalid memory address or nil pointer dereference
       > [signal SIGSEGV: segmentation violation code=0x2 addr=0x0 pc=0x10088c714]
       >
       > goroutine 19 [running]:
       > github.com/aristanetworks/goarista/dscp_test.TestDialTCPTimeoutWithTOS.func1.1()
       >         /private/tmp/nix-build-goarista-0-unstable-2025-03-24.drv-0/source/dscp/dial_test.go:82 +0x84
       > created by github.com/aristanetworks/goarista/dscp_test.TestDialTCPTimeoutWithTOS.func1 in goroutine 18
       >         /private/tmp/nix-build-goarista-0-unstable-2025-03-24.drv-0/source/dscp/dial_test.go:77 +0x134
       > FAIL    github.com/aristanetworks/goarista/dscp 0.242s
       > FAIL
       For full logs, run 'nix log /nix/store/gn9s23d7zdq9xf7hdcp8zgcd70500b87-goarista-0-unstable-2025-03-24.drv'.
error: 1 dependencies of derivation '/nix/store/mfw71i8n425h3872m8bix08m2g2jv461-review-shell.drv' failed to build
```
The aforementioned Darwin test failure
