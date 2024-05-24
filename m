From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaralyzer: 0.9.3 -> 0.9.4
Date: Fri, 24 May 2024 07:05:54 +0000
Message-ID: <314026.r2076007006@nixpkgs.nixlore.dev>
In-Reply-To: <314026@nixpkgs.nixlore.dev>
References: <314026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314026#pullrequestreview-2076007006
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/314026#issuecomment-2128724970)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-314026-1]$ ./results/yaralyzer/bin/yaralyze --version
yaralyzer 0.9.4
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
