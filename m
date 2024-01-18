From: "luisnquin" <luisnquin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Feature] Shell completions for zig compiler
Date: Thu, 18 Jan 2024 22:53:53 +0000
Message-ID: <281900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281900
X-GitHub-Login: luisnquin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The current zig package doesn't provide shell completions via the `installShellCompletion` utility. The compiler itself doesn't have a **completions** command, but the [Zig](https://github.com/ziglang) organization has the repository [github:ziglang/shell-completions](https://github.com/ziglang/shell-completions) to at least have them in **bash** and **zsh**.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281900
