From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcl,kclvm,kclvm_cli: remove darwin.cctools
Date: Fri, 26 Jul 2024 10:33:10 +0000
Message-ID: <330118.c2252471989@nixpkgs.nixlore.dev>
In-Reply-To: <330118@nixpkgs.nixlore.dev>
References: <330118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330118#issuecomment-2252471989
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> aarch64-darwin fails with
> 
> ```
> kclvm-aarch64-darwin>   = note: ld: warning: directory not found for option '-F/nix/store/gjzhqa45aa5lbrbc7xr799gfkz1aznk6-apple-framework-CoreServices-11.0.0/Library/Frameworks'
> kclvm-aarch64-darwin>           ld: warning: directory not found for option '-F/nix/store/3flja1959zg9nja49rrvi1x46ic8kznm-apple-framework-CoreAudio-11.0.0/Library/Frameworks'
> kclvm-aarch64-darwin>           ld: warning: directory not found for option '-F/nix/store/2r05qvq8x3x0krvvi4j69ma6bam2qvip-apple-framework-CoreAudioTypes-11.0.0/Library/Frameworks'
> kclvm-aarch64-darwin>           ld: framework not found CoreServices
> kclvm-aarch64-darwin>           clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
> kclvm-aarch64-darwin>
> ```

it looks like the community builder is borked cause those directories should exist.

wonder if community builder can build the og PR #327390
