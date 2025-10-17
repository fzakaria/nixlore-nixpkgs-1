From: "Coda-Coda" <Coda-Coda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: styluslabs-write: fails to launch on x86_64-linux
Date: Fri, 17 Oct 2025 00:17:25 +0000
Message-ID: <416488.c3413319047@nixpkgs.nixlore.dev>
In-Reply-To: <416488@nixpkgs.nixlore.dev>
References: <416488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416488#issuecomment-3413319047
X-GitHub-Login: Coda-Coda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have this issue, with nixpkgs at commit 3cbe716e2346710d6e1f7c559363d14e11c32a43.
However `styluslabs-write-bin` runs as expected.

The error I see is:
```
Write rb13572e
Fontconfig warning: using without calling FcInit()
nvg2: 8 x 2 threads
Segmentation fault         (core dumped) Write
```
And similarly, no window opens.

This needs to be resolved before implementing https://github.com/NixOS/nixpkgs/issues/437075.
