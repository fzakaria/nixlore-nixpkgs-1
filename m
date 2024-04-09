From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nemu: init at 3.3.1
Date: Tue, 09 Apr 2024 07:29:47 +0000
Message-ID: <302407.c2044325423@nixpkgs.nixlore.dev>
In-Reply-To: <302407@nixpkgs.nixlore.dev>
References: <302407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302407#issuecomment-2044325423
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
./results/nemu/bin/ntty
+ socat=/usr/bin/socat
+ socat_args='/tmp/ntty--help pty,raw,link=/tmp/stty--help,echo=0'
+ picocom=/usr/bin/picocom
+ start-stop-daemon -Sb -mp /tmp/ntty--help.pid -x /usr/bin/socat -- /tmp/ntty--help pty,raw,link=/tmp/stty--help,echo=0
./results/nemu/bin/ntty: line 14: start-stop-daemon: command not found
```
