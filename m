From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rust-analyzer-unwrapped: 2024-09-02 -> 2024-11-11
Date: Sat, 16 Nov 2024 22:34:49 +0000
Message-ID: <354304.rc1845252386@nixpkgs.nixlore.dev>
In-Reply-To: <354304.rc1845235105@nixpkgs.nixlore.dev>
References: <354304@nixpkgs.nixlore.dev> <354304.rc1845235105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354304#discussion_r1845252386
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

With hinting
https://github.com/user-attachments/assets/8f51f3a4-9c1a-46bc-b0ae-0b3d0de69d1d

 vs

Without hinting
https://github.com/user-attachments/assets/81123e04-051c-4649-b55a-ecbc8359c379
