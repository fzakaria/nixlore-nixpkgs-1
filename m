From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Mon, 08 Jul 2024 23:25:02 +0000
Message-ID: <307068.c2215513925@nixpkgs.nixlore.dev>
In-Reply-To: <307068@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#issuecomment-2215513925
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there's quite a number of new units we should probably look into as well:

```
system/capsule@.service
system/capsule.slice
system/ssh-access.target
system/systemd-bootctl@.service
system/systemd-bootctl.socket
system/systemd-creds@.service
system/systemd-creds.socket
system/systemd-hibernate-clear.service
system/systemd-homed-firstboot.service
system/systemd-hostnamed.socket
system/systemd-journald-sync@.service
system/systemd-mountfsd.service
system/systemd-mountfsd.socket
system/systemd-networkd-persistent-storage.service
system/systemd-nsresourced.service
system/systemd-nsresourced.socket
system/systemd-pcrlock@.service
system/systemd-pcrlock.socket
system/systemd-udev-load-credentials.service
system/systemd-vmspawn@.service
system/tpm2.target
user/capsule@.target
```
