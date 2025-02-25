From: "s1syph0s" <s1syph0s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_tenv_4.1.0=E2=86=92_4.2.4?=
Date: Tue, 25 Feb 2025 05:32:54 +0000
Message-ID: <384587.c2680631874@nixpkgs.nixlore.dev>
In-Reply-To: <384587@nixpkgs.nixlore.dev>
References: <384587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384587#issuecomment-2680631874
X-GitHub-Login: s1syph0s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I try to just update the version without changing the hashes, the build can complete, which i found very weird. The build binary also has the correct version when trying to run it.

```
$ result/bin/tenv --version
tenv version v4.2.4
```
