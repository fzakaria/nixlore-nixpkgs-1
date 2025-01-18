From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rav1d: init at 1.0.0
Date: Sat, 18 Jan 2025 02:05:41 +0000
Message-ID: <374549.c2599470438@nixpkgs.nixlore.dev>
In-Reply-To: <374549@nixpkgs.nixlore.dev>
References: <374549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374549#issuecomment-2599470438
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Compiling strum v0.26.3
       > warning: method `overlaps` is never used
       >    --> src/disjoint_mut.rs:614:8
       >     |
       > 613 | impl Bounds {
       >     | ----------- method in this implementation
       > 614 |     fn overlaps(&self, other: &Bounds) -> bool {
       >     |        ^^^^^^^^
       >     |
       >     = note: `#[warn(dead_code)]` on by default
       >
       > warning: type alias `A` is never used
       >     --> src/disjoint_mut.rs:1198:18
       >      |
       > 1198 |             type A = Vec<u8>; // Some concrete sized type.
       >      |                  ^
       >
       > warning: `rav1d` (lib) generated 2 warnings
       >     Finished `release` profile [optimized] target(s) in 23.39s
       > ninja: build stopped: subcommand failed.
```
