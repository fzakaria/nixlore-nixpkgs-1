From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-symbols: unstable-2023-11-17 -> 4.0.0-unstable-2024-05-17
Date: Fri, 17 May 2024 20:02:30 +0000
Message-ID: <312296.c2118305982@nixpkgs.nixlore.dev>
In-Reply-To: <312296@nixpkgs.nixlore.dev>
References: <312296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312296#issuecomment-2118305982
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 build failed, looked like a temporary issue?

```
remote: Compressing objects: 100% (43/43), done.
error: RPC failed; curl 92 HTTP/2 stream 5 was not closed cleanly: CANCEL (err 8)
error: 4962 bytes of body are still expected
fetch-pack: unexpected disconnect while reading sideband packet
fatal: early EOF
fatal: fetch-pack: invalid index-pack output
Unable to checkout ace1af08508a6562ef05055a606cf44ea583ce3b from https://github.com/google/material-design-icons.git.
```

@ofborg build material-symbols material-symbols.passthru.tests
