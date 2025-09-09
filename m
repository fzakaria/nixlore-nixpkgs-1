From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdpls: init at unstable-2025-08-06
Date: Tue, 09 Sep 2025 06:19:16 +0000
Message-ID: <374108.r3199443660@nixpkgs.nixlore.dev>
In-Reply-To: <374108@nixpkgs.nixlore.dev>
References: <374108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374108#pullrequestreview-3199443660
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```toml
[[language]]
auto-format = true
language-servers = ["marksman", "mdpls", "typos"]
name = "markdown"

[language-server.mdpls]
command = "/tmp/nixpkgs-reviewing-workspace.run-17573123345.rv86/nixpkgs-review-files-pr-374108-X64-Linux/pr-374108/results/mdpls-x86_64-linux/bin/mdpls"
```
https://github.com/user-attachments/assets/2dd5be8d-4d4a-4899-990f-c6499b3bd30b
```console
> ps -ef | grep -i mdpls
kachick   553361  553343  0 15:12 pts/5    00:00:00 /tmp/nixpkgs-reviewing-workspace.run-17573123345.rv86/nixpkgs-review-files-pr-374108-X64-Linux/pr-374108/results/mdpls-x86_64-linux/bin/mdpls
```
The lsp command with helix opened rendered HTML 👍

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 374108`
Commit: `54ca818f58704b8f14c6b568a5c21060a432a84d`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mdpls

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mdpls

Reviewed-by: kachick <kachick@users.noreply.github.com>
