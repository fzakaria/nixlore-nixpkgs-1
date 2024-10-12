From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlab: 5.19.0 -> 5.20.0
Date: Sat, 12 Oct 2024 19:00:45 +0000
Message-ID: <347995.c2408661988@nixpkgs.nixlore.dev>
In-Reply-To: <347995@nixpkgs.nixlore.dev>
References: <347995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347995#issuecomment-2408661988
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm the aarch64-linux build fails in a peculiar way:

```
       > error: could not compile `rayon-core` (build script) due to 1 previous error
       > error: could not compile `crossbeam-utils` (build script) due to 1 previous error
       > error: could not compile `crc32fast` (build script) due to 1 previous error
       > error: could not compile `anyhow` (build script) due to 1 previous error
       > error: could not compile `rustix` (build script) due to 1 previous error
       > error: could not compile `serde` (build script) due to 1 previous error
       > error: could not compile `thiserror` (build script) due to 1 previous error
       > error: could not compile `rustversion` (build script) due to 1 previous error
       > error: could not compile `unicode-case-mapping` (build script) due to 1 previous error
       For full logs, run 'nix log /nix/store/dqqjv01yzp577n8xn9byhxl92izn7q7n-texlab-5.20.0.drv'.
```

And in comparison the Hydra build of 5.19.0 doesn't fail...
