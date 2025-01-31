From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kimai: switch to buildComposerProject2 and tag
Date: Fri, 31 Jan 2025 21:03:12 +0000
Message-ID: <378353.c2628393809@nixpkgs.nixlore.dev>
In-Reply-To: <378353@nixpkgs.nixlore.dev>
References: <378353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378353#issuecomment-2628393809
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run `nix-build -A nixosTests.kimai`:
```
(finished: must succeed: curl -v --location --fail http://localhost/, in 2.98 seconds)
(finished: run the VM test script, in 93.42 seconds)
test script finished in 93.58s
cleanup
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/qrc496n6fsqp4p5m5h8wmw5d5jwyw5mr-python3-3.12.8/bin/python3.12)
kill vlan (pid 9)
(finished: cleanup, in 0.01 seconds)
```
