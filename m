From: "kblcuk" <kblcuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] exercism: install shell completions
Date: Sun, 29 Dec 2024 13:59:19 +0000
Message-ID: <369128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369128
X-GitHub-Login: kblcuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exercism ships both with pre-generated completions [0], and has
`completion` command to generate completions for
bash/zsh/fish/powershell.
So this makes use of the latter and `installShellCompletion`.

[0] https://github.com/exercism/cli/tree/main/shell

---
GitHub: https://github.com/NixOS/nixpkgs/pull/369128
base-commit: 38c5f8308a3cc106abd815dd14536e1bc47ccb9c
