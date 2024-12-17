From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-c: remove unused inputs, split outputs
Date: Tue, 17 Dec 2024 07:55:45 +0000
Message-ID: <365805.c2547730003@nixpkgs.nixlore.dev>
In-Reply-To: <365805@nixpkgs.nixlore.dev>
References: <365805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365805#issuecomment-2547730003
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- quickgui
- quickgui.debug
- quickgui.pubcache

  27 packages built:

- ceph
- ceph-client
- ceph-csi
- ceph.dev
- ceph.doc
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man
- collectd
- php81Extensions.amqp
- php82Extensions.amqp
- php83Extensions.amqp
- php84Extensions.amqp
- qemu_full
- qemu_full.debug
- qemu_full.doc
- qemu_full.ga
- quickemu
- rabbitmq-c
- rabbitmq-c.dev
- rsyslog
- samba4Full
- samba4Full.dev
- samba4Full.man
- sbclPackages.cl-rabbit
- sbclPackages.cl-rabbit-tests
- syslogng
- syslogng.man
