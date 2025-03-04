From: "AwesomeQubic" <AwesomeQubic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk: add PATH wrapper
Date: Tue, 04 Mar 2025 16:13:21 +0000
Message-ID: <386768.c2698196896@nixpkgs.nixlore.dev>
In-Reply-To: <386768@nixpkgs.nixlore.dev>
References: <386768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386768#issuecomment-2698196896
X-GitHub-Login: AwesomeQubic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also I cannot build binwalk like this:
> 
> ```
> failures:
> 
> ---- src/extractors/common.rs - extractors::common::Chroot::make_executable (line 513) stdout ----
> Test executable failed (exit status: 101).
> 
> stderr:
> thread 'main' panicked at src/extractors/common.rs:13:1:
> assertion `left == right` failed
>   left: false
>  right: true
> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
> 
> 
> 
> failures:
>     src/extractors/common.rs - extractors::common::Chroot::make_executable (line 513)
> 
> test result: FAILED. 22 passed; 1 failed; 3 ignored; 0 measured; 6 filtered out; finished in 0.40s
> ```

this is weird https://github.com/ReFirmLabs/binwalk/blob/v3.1.0/src/extractors/common.rs#L513 that line is a comment not a assertion
