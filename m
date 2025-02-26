From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: create music folder with systemd.tmpfiles
Date: Wed, 26 Feb 2025 16:47:36 +0000
Message-ID: <385295.c2685622148@nixpkgs.nixlore.dev>
In-Reply-To: <385295@nixpkgs.nixlore.dev>
References: <385295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385295#issuecomment-2685622148
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64-linux:
```
machine # Connection to localhost (127.0.0.1) 4533 port [tcp/*] succeeded!
(finished: waiting for TCP port 4533 on localhost, in 41.45 seconds)
(finished: run the VM test script, in 130.44 seconds)
machine # [  128.938364] navidrome[845]: time="2025-02-26T16:46:48Z" level=info msg="Configuring Media Folder" name="Music Library" path=music
test script finished in 130.90s
cleanup
kill machine (pid 11)
qemu-system-x86_64: terminating on signal 15 from pid 8 (/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/bin/python3.12)
kill vlan (pid 9)
(finished: cleanup, in 0.01 seconds)
/nix/store/qh0gwl00w99zdijqind1rnqa14ml71cj-vm-test-run-navidrome
```
aarch64-linux
```
machine # [   12.772435] navidrome[812]: time="2025-02-26T17:32:17Z" level=info msg="----> Navidrome server is ready!" address="127.0.0.1:4533" startupTime=1.92s tlsEnabled=false
machine # Connection to localhost (127.0.0.1) 4533 port [tcp/*] succeeded!
(finished: waiting for TCP port 4533 on localhost, in 2.32 seconds)
(finished: run the VM test script, in 20.10 seconds)
test script finished in 20.14s
cleanup
kill machine (pid 80074)
qemu-system-aarch64: terminating on signal 15 from pid 80070 (<unknown process>)
kill vlan (pid 80073)
(finished: cleanup, in 0.01 seconds)
/nix/store/kjn9dykxfj33i5v1rkcqm3hw6909aszk-vm-test-run-navidrome
```
