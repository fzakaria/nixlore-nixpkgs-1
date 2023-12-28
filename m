From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-hound: 1.4 -> 1.7.2 unbreak
Date: Thu, 28 Dec 2023 12:54:04 +0000
Message-ID: <276803.r1798024502@nixpkgs.nixlore.dev>
In-Reply-To: <276803@nixpkgs.nixlore.dev>
References: <276803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276803#pullrequestreview-1798024502
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/276803#issuecomment-1871137838)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-276803-1]$ ./results/git-hound/bin/git-hound -h
GitHound makes it easy to find exposed API keys on GitHub using pattern matching, targetted querying, and a robust scoring system.

Usage:
  githound [flags]

Flags:
      --all-results             Print all results, even if they do not contain secrets
      --config-file string      Supply the path to a config file.
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
