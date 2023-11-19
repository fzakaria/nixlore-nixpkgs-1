From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustc: add a compiler wrapper
Date: Sun, 19 Nov 2023 00:31:53 +0000
Message-ID: <267876.c1817700553@nixpkgs.nixlore.dev>
In-Reply-To: <267876@nixpkgs.nixlore.dev>
References: <267876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267876#issuecomment-1817700553
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/267876/checks?check_run_id=18817795845

```
       >    |
       > 39 |     remove_trailing_white_spaces, rewrite_ident, trim_left_preserve_layout, NodeIdExt,
       >    |                                                                             ^^^^^^^^^
       >
       > Some errors have detailed explanations: E0432, E0463, E0531, E0532.
       > For more information about an error, try `rustc --explain E0432`.
       > warning: `rustfmt-nightly` (lib) generated 2 warnings
       > error: could not compile `rustfmt-nightly` (lib) due to 36 previous errors; 2 warnings emitted
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/w976jw4qlym72sancymmbkw27fq2dp4k-rustfmt-x86_64-unknown-linux-musl-1.74.0.drv'.
```
