From: "minhtrancccp" <minhtrancccp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cloudflare-warp: shell completions unavailable
Date: Thu, 27 Feb 2025 15:16:04 +0000
Message-ID: <385573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385573
X-GitHub-Login: minhtrancccp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since `warp-cli` supports generating shell completions, it would be great if nixpkgs could generate completions in post-installation

`warp-cli help generate-completions`
```log
Generate completions for a given shell and print to stdout

Usage: warp-cli generate-completions [OPTIONS] <SHELL>

Arguments:
  <SHELL>  [possible values: bash, elvish, fish, powershell, zsh]

Options:
      --no-paginate  Disable automatic pagination
  -h, --help         Print help
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/385573
