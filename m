From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-utils: add musl compatibility patches
Date: Sat, 16 Nov 2024 21:53:32 +0000
Message-ID: <342711.c2480821579@nixpkgs.nixlore.dev>
In-Reply-To: <342711@nixpkgs.nixlore.dev>
References: <342711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342711#issuecomment-2480821579
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS test fails, but it does not look related
```
server # [    8.603278] krb5kdc[697]: Cannot open DB2 database '/var/lib/krb5kdc/principal': No such file or directory - while initializing database for realm NFS.TEST
server # [    8.772657] dhcpcd[698]: eth0: carrier acquired
server # [    8.775485] systemd[1]: Started Getty on tty1.
server # [    8.777683] systemd[1]: Reached target Login Prompts.
server # [    8.611163] kadmind[696]: Cannot open DB2 database '/var/lib/krb5kdc/principal': No such file or directory while initializing, aborting
server # [    8.613681] krb5kdc[697]: krb5kdc: cannot initialize realm NFS.TEST - see log file for details
server # [    8.617181] kadmind[696]: kadmind: Cannot open DB2 database '/var/lib/krb5kdc/principal': No such file or directory while initializing, aborting
```
