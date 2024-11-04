From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-web: switch to apple-sdk_11
Date: Mon, 04 Nov 2024 06:55:34 +0000
Message-ID: <352923.c2453938587@nixpkgs.nixlore.dev>
In-Reply-To: <352923@nixpkgs.nixlore.dev>
References: <352923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352923#issuecomment-2453938587
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`jellyfin-ffmpeg` fails on `x86_64-darwin with errors of the following kind:
```
libavdevice/avfoundation.m:765:41: error: must use 'enum' tag to refer to type 'AVMediaType'
static NSArray* getDevicesWithMediaType(AVMediaType mediaType) {
                                        ^
                                        enum
```

This could be related to https://github.com/NixOS/nixpkgs/pull/353338.
