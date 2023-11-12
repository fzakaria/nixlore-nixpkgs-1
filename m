From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustc: allow building/git-bisecting without tarballs
Date: Sun, 12 Nov 2023 09:23:03 +0000
Message-ID: <266971.rc1390369468@nixpkgs.nixlore.dev>
In-Reply-To: <266971.patch.d43e8d5549d4@nixpkgs.nixlore.dev>
References: <266971@nixpkgs.nixlore.dev> <266971.patch.d43e8d5549d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266971#discussion_r1390369468
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -939,3 +939,67 @@ Fenix also has examples with `buildRustPackage`,
>  [crane](https://github.com/ipetkov/crane),
>  [naersk](https://github.com/nix-community/naersk),
>  and cross compilation in its [Examples](https://github.com/nix-community/fenix#examples) section.
> +## Using `git bisect` on the Rust compiler {#using-git-bisect-on-the-rust-compiler}

I think some markdown implementation want to have new lines between sections? Not sure if I recall this correctly

```suggestion

## Using `git bisect` on the Rust compiler {#using-git-bisect-on-the-rust-compiler}
```
