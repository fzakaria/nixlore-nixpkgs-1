From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libtesseract from Hydra is unsigned on Darwin
Date: Sun, 12 Nov 2023 02:44:24 +0000
Message-ID: <266778.c1806982084@nixpkgs.nixlore.dev>
In-Reply-To: <266778@nixpkgs.nixlore.dev>
References: <266778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266778#issuecomment-1806982084
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ codesign -vv /nix/store/ycsnhmhjj1xwgx2ljqxnifgc8id3y4yy-zlib-1.3/lib/libz.1.3.dylib
/nix/store/ycsnhmhjj1xwgx2ljqxnifgc8id3y4yy-zlib-1.3/lib/libz.1.3.dylib: valid on disk
/nix/store/ycsnhmhjj1xwgx2ljqxnifgc8id3y4yy-zlib-1.3/lib/libz.1.3.dylib: satisfies its Designated Requirement
```
