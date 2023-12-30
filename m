From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lemmy-{server,ui}:_0.18.5_=E2=86=92_0.19.1?=
Date: Sat, 30 Dec 2023 14:56:41 +0000
Message-ID: <274794.c1872543120@nixpkgs.nixlore.dev>
In-Reply-To: <274794@nixpkgs.nixlore.dev>
References: <274794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274794#issuecomment-1872543120
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this error, while it was running lemmy server unit tests (build itself for ui and server went ok):
```
test session_middleware::tests::test_session_auth ... FAILED
```
That leads to:
https://github.com/LemmyNet/lemmy/issues/3979
