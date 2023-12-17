From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trufflehog: 3.63.1 -> 3.63.4
Date: Sun, 17 Dec 2023 10:05:22 +0000
Message-ID: <272567.c1859104455@nixpkgs.nixlore.dev>
In-Reply-To: <272567@nixpkgs.nixlore.dev>
References: <272567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272567#issuecomment-1859104455
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to work with the --no-update flag, but I would consider this a broken package.

The TUI part is broken for now. The CLI works fine with `--no-update`:

```bash
trufflehog git https://github.com/trufflesecurity/test_keys --only-verified --no-update
```
