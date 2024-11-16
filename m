From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rust-analyzer-unwrapped: 2024-09-02 -> 2024-11-11
Date: Sat, 16 Nov 2024 22:32:40 +0000
Message-ID: <354304.rc1845252145@nixpkgs.nixlore.dev>
In-Reply-To: <354304.rc1845235105@nixpkgs.nixlore.dev>
References: <354304@nixpkgs.nixlore.dev> <354304.rc1845235105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354304#discussion_r1845252145
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rust-analyzer/test-neovim-lsp.nix b/pkgs/development/tools/rust/rust-analyzer/test-neovim-lsp.nix
> @@ -1,62 +1,77 @@
> [...]
> -  testRustSrc = /* rust */ ''
> -    fn main() {
> -      let mut var = vec![None];
> -      var.push(Some("hello".to_owned()));
> -    }
> -  '';
> +    testRustSrc = # Rust
> +      ''

These are used for syntax highlighting with treesitter. It's your derivation, so I can... but, I find it helpful for looking at these scripts that are embedded in nix files.
