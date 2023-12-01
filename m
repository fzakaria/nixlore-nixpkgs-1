From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: 6.0 -> 6.1
Date: Fri, 01 Dec 2023 16:10:25 +0000
Message-ID: <271399.c1836371938@nixpkgs.nixlore.dev>
In-Reply-To: <271399@nixpkgs.nixlore.dev>
References: <271399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271399#issuecomment-1836371938
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ffmpeg-6` (and the `-headless` and `-full`) variants don't compile for me on x86_64 NixOS, due to lack of some nvidia library:

```
ERROR: cuvid requested, but not all dependencies are satisfied: ffnvcodec
```
