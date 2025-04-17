From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Thu, 17 Apr 2025 16:37:09 +0000
Message-ID: <369283.c2813510460@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#issuecomment-2813510460
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

["Build Nixpkgs Manual v2" action is failing](https://github.com/NixOS/nixpkgs/actions/workflows/manual-nixpkgs-v2.yml) since this PR was merged.
```
 Error: Code block mismatch detected in: /nix/store/q7hw0h0ymg8gbdmihmqr292l2njxncsv-doc/languages-frameworks/typst.section.md (preset: nixfmt, language: nix)
Validate, execute and optionally rewrite code blocks in Markdown files based on arbitrary commands

Usage: mdcr [OPTIONS] --config <CONFIG> <PATH>

Arguments:
  <PATH>  Path to the Markdown file or directory

Options:
      --config <CONFIG>  Path to the config JSON file
      --check            Run in check mode (do not write changes)
      --dry-run          Simulate changes, but don't write files
      --log <LOG>        Log level (error, warn, info, debug, trace) [default: warn] [possible values: error, warn, info, debug, trace]
      --verbose          Verbose mode (set the log level to `trace`)
  -h, --help             Print help
  -V, --version          Print version
Error:  command failed. Please make sure the Nix code snippets in Markdown files are correctly formatted.

Run this command from the Nixpkgs repository root for automatic formatting:

    mdcr --log debug --config /home/runner/work/nixpkgs/nixpkgs/doc/tests/mdcr-config.toml /home/runner/work/nixpkgs/nixpkgs/doc
```
