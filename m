From: "FraGag" <FraGag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vscode-extensions.vadimcn.vscode-lldb
Date: Mon, 10 Feb 2025 05:35:52 +0000
Message-ID: <380743.c2646963397@nixpkgs.nixlore.dev>
In-Reply-To: <380743@nixpkgs.nixlore.dev>
References: <380743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380743#issuecomment-2646963397
X-GitHub-Login: FraGag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While working on #380775, I realized that I read [the code](https://github.com/NixOS/nixpkgs/blob/6eba2ef25a17bd11bd3aeea237c77e05d8677c94/pkgs/applications/editors/vscode/extensions/vadimcn.vscode-lldb/lldb.nix) too quickly and missed the fact that the private lldb is actually based on the standard derivation for lldb. Therefore, the fix I made for #380196 actually fixes `vscode-extensions.vadimcn.vscode-lldb` as well.

Closing as a duplicate of #380196.
