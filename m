From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-web: switch to apple-sdk_11
Date: Mon, 04 Nov 2024 14:45:32 +0000
Message-ID: <352923.c2454904937@nixpkgs.nixlore.dev>
In-Reply-To: <352923@nixpkgs.nixlore.dev>
References: <352923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352923#issuecomment-2454904937
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `jellyfin-ffmpeg` fails on `x86_64-darwin with errors of the following kind:
> 
> ```
> libavdevice/avfoundation.m:765:41: error: must use 'enum' tag to refer to type 'AVMediaType'
> static NSArray* getDevicesWithMediaType(AVMediaType mediaType) {
>                                         ^
>                                         enum
> ```
> 
> This could be related to #353338.

Yeah, looks like something changed from the time I opened PR to master, now. I can build it on branch and nixpkgs-review fails with that. ~Saw they just had some releases, gonna try bumping it real quick.~
