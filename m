From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: recoll: recollindex: filters/rcljoplin.py broken
Date: Tue, 14 May 2024 12:08:51 +0000
Message-ID: <311619.c2110038080@nixpkgs.nixlore.dev>
In-Reply-To: <311619@nixpkgs.nixlore.dev>
References: <311619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311619#issuecomment-2110038080
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure how to trigger the issue either -- on linux if i run from an empty directory it seems fine.

```
$ ../result/bin/recollindex -i .
:3:common/rclinit.cpp:391::Recoll 1.37.5 + Xapian 1.4.25 [/home/anna/.recoll]
:3:index/recollindex.cpp:721::recollindex: changing current directory to [/tmp]
:3:common/rclconfig.cpp:1834::RclConfig: pid/lock file: /run/user/1003/recoll-bec24836798d2b42df56578c194cb359-index.pid
:3:index/recollindex.cpp:785::recollindex: starting up. Cmdline: [../result/bin/recollindex -i .] now: Tue May 14 12:08:25 2024
:3:rcldb/rcldb.cpp:2072::Db::waitUpdIdle: total xapian work 0 mS
:3:rcldb/rcldb.cpp:2072::Db::waitUpdIdle: total xapian work 0 mS
:3:rcldb/rcldb.cpp:2072::Db::waitUpdIdle: total xapian work 0 mS
```
