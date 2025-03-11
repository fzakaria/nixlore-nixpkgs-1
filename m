From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: create music folder with systemd.tmpfiles
Date: Tue, 11 Mar 2025 19:51:28 +0000
Message-ID: <385295.c2715535251@nixpkgs.nixlore.dev>
In-Reply-To: <385295@nixpkgs.nixlore.dev>
References: <385295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385295#issuecomment-2715535251
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux success after force-push: `nix-build -A nixosTests.navidrome`
```
machine # [   10.137920] navidrome[815]: time="2025-03-11T19:50:33Z" level=warning msg="Could not get background images from image service" error="item not found"
machine # [   10.175100] navidrome[815]: time="2025-03-11T19:50:33Z" level=info msg="----> Navidrome server is ready!" address="127.0.0.1:4533" startupTime=1.29s tlsEnabled=false
machine # Connection to localhost (127.0.0.1) 4533 port [tcp/*] succeeded!
(finished: waiting for TCP port 4533 on localhost, in 1.23 seconds)
(finished: run the VM test script, in 15.03 seconds)
machine # [   10.784933] dhcpcd[771]: eth0: soliciting an IPv6 router
machine # [   10.785884] dhcpcd[771]: eth0: Router Advertisement from fe80::2
machine # [   10.786202] dhcpcd[771]: eth0: adding address fec0::5054:ff:fe12:3456/64
machine # [   10.786512] dhcpcd[771]: eth0: adding route to fec0::/64
machine # [   10.786784] dhcpcd[771]: eth0: adding default route via fe80::2
test script finished in 15.07s
cleanup
kill machine (pid 70892)
qemu-system-aarch64: terminating on signal 15 from pid 70878 (<unknown process>)
kill vlan (pid 70883)
(finished: cleanup, in 0.01 seconds)
/nix/store/5m1qnvidxkzcagpkbsnr2iy9457khdf8-vm-test-run-navidrome
```
