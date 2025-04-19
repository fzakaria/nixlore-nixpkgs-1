From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] doc: cleanup
Date: Sat, 19 Apr 2025 21:26:27 +0000
Message-ID: <400164.rc2051583148@nixpkgs.nixlore.dev>
In-Reply-To: <400164.patch.3218a4204f02@nixpkgs.nixlore.dev>
References: <400164@nixpkgs.nixlore.dev> <400164.patch.3218a4204f02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400164#discussion_r2051583148
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -28,14 +28,14 @@ Rust applications are packaged by using the `buildRustPackage` helper from `rust
> [...]
>    version = "14.1.1";
>  
>    src = fetchFromGitHub {
>      owner = "BurntSushi";
> -    repo = pname;
> -    rev = version;
> +    repo = "ripgrep";
> +    tag = version;

```suggestion
    tag = finalAttrs.version;
```
