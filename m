From: "ZhiZe-ZG" <ZhiZe-ZG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: joplin-desktop: not support input method
Date: Thu, 06 Feb 2025 01:37:51 +0000
Message-ID: <379470.c2638431269@nixpkgs.nixlore.dev>
In-Reply-To: <379470@nixpkgs.nixlore.dev>
References: <379470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379470#issuecomment-2638431269
X-GitHub-Login: ZhiZe-ZG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discovered that the issue is caused by the sandbox mode in Electron. Disabling sandbox mode can resolve it.

Use the following command line launch joplin without sandbox:

```shell
joplin-desktop --no-sandbox
```
