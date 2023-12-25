From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust: set sourceProvenance for bootstrap binary
Date: Mon, 25 Dec 2023 19:51:09 +0000
Message-ID: <275214.rc1436146090@nixpkgs.nixlore.dev>
In-Reply-To: <275214.patch.e25b2d4e377b@nixpkgs.nixlore.dev>
References: <275214@nixpkgs.nixlore.dev> <275214.patch.e25b2d4e377b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275214#discussion_r1436146090
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/binary.nix b/pkgs/development/compilers/rust/binary.nix
> @@ -71,6 +72,7 @@ rec {
>  
>      meta = with lib; {
>        homepage = "http://www.rust-lang.org/";

```suggestion
      homepage = "https://doc.rust-lang.org/cargo/";
```
