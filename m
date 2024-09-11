From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 256.4 -> 256.6
Date: Wed, 11 Sep 2024 23:52:15 +0000
Message-ID: <341209.c2344988455@nixpkgs.nixlore.dev>
In-Reply-To: <341209@nixpkgs.nixlore.dev>
References: <341209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341209#issuecomment-2344988455
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to make my machine sweat tonight compiling and running these tests:

```
nixosTests.systemd
nixosTests.systemd-analyze
nixosTests.systemd-binfmt
nixosTests.systemd-boot
nixosTests.systemd-bpf
nixosTests.systemd-confinement
nixosTests.systemd-coredump
nixosTests.systemd-credentials-tpm2
nixosTests.systemd-cryptenroll
nixosTests.systemd-escaping
nixosTests.systemd-homed
nixosTests.systemd-initrd-btrfs-raid
nixosTests.systemd-initrd-luks-empty-passphrase
nixosTests.systemd-initrd-luks-fido2
nixosTests.systemd-initrd-luks-keyfile
nixosTests.systemd-initrd-luks-password
nixosTests.systemd-initrd-luks-tpm2
nixosTests.systemd-initrd-luks-unl0kr
nixosTests.systemd-initrd-modprobe
nixosTests.systemd-initrd-networkd-ssh
nixosTests.systemd-initrd-shutdown
nixosTests.systemd-initrd-simple
nixosTests.systemd-initrd-swraid
nixosTests.systemd-initrd-vlan
nixosTests.systemd-journal
nixosTests.systemd-journal-upload
nixosTests.systemd-lock-handler
nixosTests.systemd-machinectl
nixosTests.systemd-misc
nixosTests.systemd-networkd
nixosTests.systemd-networkd-bridge
nixosTests.systemd-networkd-dhcpserver
nixosTests.systemd-networkd-dhcpserver-static-leases
nixosTests.systemd-networkd-ipv6-prefix-delegation
nixosTests.systemd-networkd-vrf
nixosTests.systemd-no-tainted
nixosTests.systemd-nspawn
nixosTests.systemd-nspawn-configfile
nixosTests.systemd-oomd
nixosTests.systemd-portabled
nixosTests.systemd-resolved
nixosTests.systemd-shutdown
nixosTests.systemd-sysupdate
nixosTests.systemd-sysusers-immutable
nixosTests.systemd-sysusers-mutable
nixosTests.systemd-timesyncd
nixosTests.systemd-timesyncd-nscd-dnssec
nixosTests.systemd-user-linger
nixosTests.systemd-user-tmpfiles-rules
nixosTests.systemd-userdbd
```
