From: "ilaumjd" <ilaumjd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: add linux plartform, 0.47.10 -> 0.54.3
Date: Fri, 27 Sep 2024 00:53:05 +0000
Message-ID: <338533.c2378197985@nixpkgs.nixlore.dev>
In-Reply-To: <338533@nixpkgs.nixlore.dev>
References: <338533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338533#issuecomment-2378197985
X-GitHub-Login: ilaumjd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, been a long time since i take a look at this.
Yeah, i will update to remove aarch64-linux and the hooks, also with update to the latest version.

```
 install -Dm755 ${srcName}_linux $out/bin/swiftformat
```
As for this, `srcName` already contains `_linux` so this should not be necessary. I was wondering why is file not found on x86_64-linux, i'm using this for my local testing and it works.
