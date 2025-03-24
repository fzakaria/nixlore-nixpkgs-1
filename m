From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ffmpeg-full
Date: Mon, 24 Mar 2025 17:51:17 +0000
Message-ID: <392771.c2748964488@nixpkgs.nixlore.dev>
In-Reply-To: <392771@nixpkgs.nixlore.dev>
References: <392771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392771#issuecomment-2748964488
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build error message specifies that the version of `lcevc_dec` not greater-than-or-equal to `2.0.0`.

```
ffmpeg-full> ERROR: lcevc_dec >= 2.0.0 not found using pkg-config
ffmpeg-full>
ffmpeg-full> If you think configure made a mistake, make sure you are using the latest
ffmpeg-full> version from Git.  If the latest version fails, report the problem to the
ffmpeg-full> ffmpeg-user@ffmpeg.org mailing list or IRC #ffmpeg on irc.libera.chat.
ffmpeg-full> Include the log file "ffbuild/config.log" produced by configure as this will help
ffmpeg-full> solve the problem.
```

At the time of writing this, nixpkgs `master` is at `995d7da02d6d3c46773ee549c919e6d53169000e`. But package `lcevcdec` is at [version `3.3.5`](https://github.com/NixOS/nixpkgs/blob/995d7da02d6d3c46773ee549c919e6d53169000e/pkgs/by-name/lc/lcevcdec/package.nix#L21).
