From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hash mismatch in qemu-8.2.3
Date: Tue, 14 May 2024 06:16:47 +0000
Message-ID: <311497.c2109369785@nixpkgs.nixlore.dev>
In-Reply-To: <311497@nixpkgs.nixlore.dev>
References: <311497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311497#issuecomment-2109369785
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's... super weird. download.qemu.org says the tarballs last modified date was April 25th (before I even opened the PR):
```
qemu-8.2.3-reupload.tar.bz2                        06-May-2024 13:59           156774533
qemu-8.2.3-reupload.tar.bz2.sig                    06-May-2024 13:59                 310
qemu-8.2.3-reupload.tar.xz                         06-May-2024 13:59           129917944
qemu-8.2.3-reupload.tar.xz.sig                     06-May-2024 14:00                 310
qemu-8.2.3.tar.bz2                                 25-Apr-2024 02:18           156774533
qemu-8.2.3.tar.bz2.sig                             25-Apr-2024 02:18                 310
qemu-8.2.3.tar.xz                                  25-Apr-2024 02:18           129917944
qemu-8.2.3.tar.xz.sig                              25-Apr-2024 02:18                 310
```

Maybe we should use the [gitlab tarball](https://gitlab.com/qemu-project/qemu/-/archive/v8.2.3/qemu-8.2.3.tar.gz) instead?
