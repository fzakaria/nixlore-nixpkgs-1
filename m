From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite-cli: add fish completion
Date: Mon, 05 Feb 2024 21:47:10 +0000
Message-ID: <285364.r1863867823@nixpkgs.nixlore.dev>
In-Reply-To: <285364@nixpkgs.nixlore.dev>
References: <285364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285364#pullrequestreview-1863867823
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The content of `$out/share/fish/vendor_completions.d/gt.fish` is
```
UNCAUGHT EXCEPTION: spawn git ENOENT
UNCAUGHT EXCEPTION: Error: spawn git ENOENT
    at ChildProcess._handle.onexit (node:internal/child_process:286:19)
    at onErrorNT (node:internal/child_process:484:16)
    at process.processTicksAndRejections (node:internal/process/task_queues:82:21)
```
