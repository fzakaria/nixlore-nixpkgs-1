From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nv-codec-headers-12: 12.0.16.0 -> 12.1.14.0; ffmpeg: 6.0 -> 6.1; jellyfin-ffmpeg: 6.0-7 -> 6.0.1-1
Date: Tue, 28 Nov 2023 09:05:38 +0000
Message-ID: <270429.r1752380891@nixpkgs.nixlore.dev>
In-Reply-To: <270429@nixpkgs.nixlore.dev>
References: <270429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270429#pullrequestreview-1752380891
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Building ffmpeg-full throws a bunch of errors like this:

```
libavutil/hwcontext_vulkan.c:437:63: error: 'FF_VK_KHR_VIDEO_DECODE_QUEUE' undeclared here (not in a function); did you mean 'FF_VK_EXT_VIDEO_DECODE_QUEUE'?                                                  [0/1835]
  437 |     { VK_KHR_VIDEO_DECODE_QUEUE_EXTENSION_NAME,               FF_VK_KHR_VIDEO_DECODE_QUEUE     },  
      |                                                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~         
      |                                                               FF_VK_EXT_VIDEO_DECODE_QUEUE         
```
