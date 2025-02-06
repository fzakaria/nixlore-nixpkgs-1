From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emilua: 0.11.1 -> 0.11.4
Date: Thu, 06 Feb 2025 00:52:58 +0000
Message-ID: <379682.c2638362555@nixpkgs.nixlore.dev>
In-Reply-To: <379682@nixpkgs.nixlore.dev>
References: <379682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379682#issuecomment-2638362555
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, during the build there is a huge number of warnings like this:

```
../src/ipc_actor.cpp:1781:18: warning: ignoring return value of 'ssize_t write(int, const void*, size_t)' declared with attribute 'warn_unused_result' [-Wunused-result]
 1781 |             write(fds[0], buf, 1);
      |             ~~~~~^~~~~~~~~~~~~~~~
```
