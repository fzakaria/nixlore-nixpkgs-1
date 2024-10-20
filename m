From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustdesk: 1.3.0 -> 1.3.1
Date: Sun, 20 Oct 2024 19:13:39 +0000
Message-ID: <349891.c2425182827@nixpkgs.nixlore.dev>
In-Reply-To: <349891@nixpkgs.nixlore.dev>
References: <349891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349891#issuecomment-2425182827
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
  cargo:warning=src/platform/macos.mm:1:9: fatal error: 'AVFoundation/AVFoundation.h' file not found
┃        >   cargo:warning=#import <AVFoundation/AVFoundation.h>
┃        >   cargo:warning=        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
┃        >   cargo:warning=1 error generated.
┃        >
┃        >   --- stderr
┃        >
┃        >
┃        >   error occurred: Command env -u IPHONEOS_DEPLOYMENT_TARGET "/nix/store/22a6p8311lg3z4ksrjbj018i7z3vgkva-clang-wrapper-16.0.6/bin/cc" "-O3" "-ffunction-sections" "-fdata-sec…
┃        >
