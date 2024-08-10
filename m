From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustup: 1.26.0 -> 1.27.1
Date: Sat, 10 Aug 2024 16:24:15 +0000
Message-ID: <332809.c2282200456@nixpkgs.nixlore.dev>
In-Reply-To: <332809@nixpkgs.nixlore.dev>
References: <332809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332809#issuecomment-2282200456
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, running again on `x86_64-darwin`:

```
rustup> failures:
rustup>     suite::cli_exact::default_none
rustup>     suite::cli_misc::toolchains_symlink
rustup>     suite::cli_misc::version_mentions_rustc_version_confusion
rustup>     suite::cli_v2::remove_override_with_multiple_overrides
rustup>     suite::cli_v2::remove_toolchain
```

I’ll just disable tests again on Darwin.
