From: "Some1and2-XC" <Some1and2-XC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust-analyzer: does not find symbols from rust stdlib
Date: Thu, 18 Sep 2025 05:27:58 +0000
Message-ID: <386155.c3305480749@nixpkgs.nixlore.dev>
In-Reply-To: <386155@nixpkgs.nixlore.dev>
References: <386155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386155#issuecomment-3305480749
X-GitHub-Login: Some1and2-XC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue effects me as well. It feels very difficult to use my nix instance for programming because this bug is very very annoying. This happens when rust-analyzer is installed through mason as well as through nix pkgs.

This error may be helpful to someone:
```
[DEBUG][2025-09-18 02:20:37] .../vim/lsp/rpc.lua:391	"rpc.receive"	{ jsonrpc = "2.0", method = "experimental/serverStatus", params = { health = "warning", message = "Workspace `/path/Cargo.toml` has sysroot errors: can't load standard library from sysroot\n/nix/store/5iwrmym4ppia74plr3bfsv641vh70jx2-rustc-1.87.0\n(discovered via `rustc --print sysroot`)\ntry installing `rust-src` the same way you installed `rustc`", quiescent = true } }
```

NixOS 25.11.20250624.30a61f0 (Xantusia) x86_64
/nix/store/1l4nm55xcq55cdp1xz3x5mfgr4c24058-source
