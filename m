From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_speakersafetyd:_1.0.2_=E2=86=92_1.1.2;_refactor?= =?utf-8?q?_package;_add_myself_as_maintainer?=
Date: Sun, 29 Jun 2025 11:31:58 +0000
Message-ID: <420070.c3016611510@nixpkgs.nixlore.dev>
In-Reply-To: <420070@nixpkgs.nixlore.dev>
References: <420070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420070#issuecomment-3016611510
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

speakersafetyd does not start after this PR:

```
Jun 29 13:31:32 m1 systemd[1]: speakersafetyd.service: Main process exited, code=exited, status=217/USER
Jun 29 13:31:32 m1 systemd[1]: speakersafetyd.service: Failed with result 'exit-code'.
Jun 29 13:31:33 m1 systemd[1]: speakersafetyd.service: Scheduled restart job, restart counter is at 9.
Jun 29 13:31:33 m1 systemd[1]: Started Speaker Protection Daemon.
Jun 29 13:31:33 m1 (rsafetyd)[53464]: speakersafetyd.service: Failed to determine user credentials: No such process
Jun 29 13:31:33 m1 (rsafetyd)[53464]: speakersafetyd.service: Failed at step USER spawning /nix/store/60ab1m1ww3cik6h4q8r8bw7hh2ipqw43-speakersafetyd-1.1.2/bin/speakersafetyd: No such process
