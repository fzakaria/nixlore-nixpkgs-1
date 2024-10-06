From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_josm:_19207_=E2=86=92_19230?=
Date: Sun, 06 Oct 2024 09:51:09 +0000
Message-ID: <346511.c2395372486@nixpkgs.nixlore.dev>
In-Reply-To: <346511@nixpkgs.nixlore.dev>
References: <346511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346511#issuecomment-2395372486
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having troubles building this at the moment:
``` console
$ nix log /nix/store/h2jzwg7ahg3yl4jf90h31hh0ad9ndh7g-tested-r19230.drv
exporting https://josm.openstreetmap.de/svn/trunk/native/linux/tested (r19230) into /nix/store/4v6h8ycrvpdsgdky80k70rp3cx3v6mk4-tested-r19230
svn: E170013: Unable to connect to a repository at URL 'https://josm.openstreetmap.de/svn/trunk/native/linux/tested'
svn: E230001: Server SSL certificate verification failed: certificate has expired, issuer is not trusted
```
Curiously I am able to open <https://josm.openstreetmap.de/> in Firefox and the CI seemes to have passed so I'm not certain what the issue is.
