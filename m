From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gperf: 3.1 -> 3.3
Date: Sun, 04 May 2025 21:00:49 +0000
Message-ID: <400261.c2849414777@nixpkgs.nixlore.dev>
In-Reply-To: <400261@nixpkgs.nixlore.dev>
References: <400261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400261#issuecomment-2849414777
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`chromium` will neeed a backport of an upstream fix (or a pin of older `gperf`): https://chromium-review.googlesource.com/c/chromium/src/+/6445471

Otherwise it will fail to build as:

```
       > gen/third_party/blink/renderer/platform/color_data.cc:146:7: error: fallthrough annotation does not directly precede switch label
       >   146 |       [[fallthrough]];
       >       |       ^
```
