From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pg=5Ftileserv:_1.0.10_=E2=86=92_1.0.11?=
Date: Tue, 06 Feb 2024 09:03:41 +0000
Message-ID: <285856.c1929063689@nixpkgs.nixlore.dev>
In-Reply-To: <285856@nixpkgs.nixlore.dev>
References: <285856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285856#issuecomment-1929063689
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When accessing `http://localhost:7800` it complains about missing

```
open ./assets/index.html: no such file or directory
```

but this is not a new problem.
