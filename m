From: "poliorcetics" <poliorcetics@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cargo-expand (aarch64-darwin)
Date: Mon, 20 Jan 2025 21:49:47 +0000
Message-ID: <374458.c2603273088@nixpkgs.nixlore.dev>
In-Reply-To: <374458@nixpkgs.nixlore.dev>
References: <374458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374458#issuecomment-2603273088
X-GitHub-Login: poliorcetics
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading the issue, it seems a patch to `bat` adding something like

```toml
# In the [package] table of `Cargo.toml`
include = ["src/syntax_mapping/builtins/macos/.gitkeep"]
```

could help ?

EDIT: Or including https://github.com/sharkdp/bat/commit/498df11a509051f23155039142b0d74c18e31b60 as a patch
