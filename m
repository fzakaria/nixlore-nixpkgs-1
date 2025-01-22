From: "maxammann" <maxammann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cargo-llvm-cov in aarch64-darwin
Date: Wed, 22 Jan 2025 13:42:10 +0000
Message-ID: <351574.c2607284059@nixpkgs.nixlore.dev>
In-Reply-To: <351574@nixpkgs.nixlore.dev>
References: <351574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351574#issuecomment-2607284059
X-GitHub-Login: maxammann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's definitely still broken:

```
error[E0463]: can't find crate for `profiler_builtins`
  |
  = note: the compiler may have been built without the profiler runtime
```
