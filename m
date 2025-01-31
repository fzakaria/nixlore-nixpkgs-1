From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] movim: switch to buldComposerProject2
Date: Fri, 31 Jan 2025 22:40:53 +0000
Message-ID: <378364.c2628518617@nixpkgs.nixlore.dev>
In-Reply-To: <378364@nixpkgs.nixlore.dev>
References: <378364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378364#issuecomment-2628518617
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run `nix-build -A nixosTests.movim`:

```
(finished: must succeed: curl -L --fail-with-body --max-redirs 1 -b /tmp/cookies http://movim.local/chat, in 0.64 seconds)
(finished: run the VM test script, in 74.56 seconds)
test script finished in 74.76s
cleanup
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/qrc496n6fsqp4p5m5h8wmw5d5jwyw5mr-python3-3.12.8/bin/python3.12)
kill vlan (pid 9)
(finished: cleanup, in 0.01 seconds)
/nix/store/8v445x55541igsijffc9v0hcpq5kx50p-vm-test-run-movim-standard
```
