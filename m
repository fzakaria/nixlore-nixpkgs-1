From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rust-analyzer-unwrapped: 2024-09-02 -> 2024-11-11
Date: Sat, 16 Nov 2024 20:36:00 +0000
Message-ID: <354304.rc1845235105@nixpkgs.nixlore.dev>
In-Reply-To: <354304.patch.2fa0afb7fd6b@nixpkgs.nixlore.dev>
References: <354304@nixpkgs.nixlore.dev> <354304.patch.2fa0afb7fd6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354304#discussion_r1845235105
X-GitHub-Login: oxalica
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

This inline comment messes up with formatting. Please remove it and nixfmt should format them with one less indentation.
