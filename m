From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox, thunderbird: enable wrapped derivations for darwin
Date: Fri, 31 Jan 2025 05:06:22 +0000
Message-ID: <377863.c2626312541@nixpkgs.nixlore.dev>
In-Reply-To: <377863@nixpkgs.nixlore.dev>
References: <377863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377863#issuecomment-2626312541
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are still some issues with permissions and desktopNames that contain spaces.

```
error: builder for '/nix/store/330b864hl8jvvrlwd8ndpzjjiz6w8psv-firefox-135.0b9.drv' failed with exit code 127;
       last 2 log lines:
       > structuredAttrs is enabled
       > /nix/store/5i17z2h5x7k2cwas12hyx0q88mz4ddfz-stdenv-darwin/setup: line 1758: Developer: command not found
       
error: builder for '/nix/store/gqlbj1mxiphkfbddd63wkrirvchkkm63-thunderbird-128.6.0esr.drv' failed with exit code 1;
       last 3 log lines:
       > structuredAttrs is enabled
       > strings: error: unknown argument '-d'
       > mv: cannot move '/nix/store/lcm4y9xbrnnz9xi621xyhwpl9l1zwq8k-thunderbird-128.6.0esr/Applications/Thunderbird.app/Contents/MacOS/thunderbird' to '/nix/store/lcm4y9xbrnnz9xi621xyhwpl9l1zwq8k-thunderbird-128.6.0esr/Applications/Thunderbird.app/Contents/MacOS/.thunderbird-old': Permission denied
```
