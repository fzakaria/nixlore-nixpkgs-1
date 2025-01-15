From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lldb_14
Date: Wed, 15 Jan 2025 03:31:23 +0000
Message-ID: <373400.c2591568905@nixpkgs.nixlore.dev>
In-Reply-To: <373400@nixpkgs.nixlore.dev>
References: <373400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373400#issuecomment-2591568905
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what builds with `vscode-extensions.vadimcn.vscode-lldb`. https://github.com/NixOS/nixpkgs/blob/0bd024d34eb07cef235f94258423f40a41182088/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/lldb.nix

Looks like its setup to build lldb using a forked version of llvm for `extra Rust support`. I don't know how true that is anymore.
