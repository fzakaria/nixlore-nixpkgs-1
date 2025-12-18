From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: enable tests
Date: Thu, 18 Dec 2025 12:54:21 +0000
Message-ID: <404902.c3670151686@nixpkgs.nixlore.dev>
In-Reply-To: <404902@nixpkgs.nixlore.dev>
References: <404902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404902#issuecomment-3670151686
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, at least on 6fa7d7718776e23760d5f88dbcd3b3741cd1fa90 (master as of me writing this comment), I can confirm that at least some tests are running fine as part of the `checkPhase`:

```
Ok:                231
Fail:              0
Skipped:           3
```

Maybe there's something weird going on with 259? I can take a look.
