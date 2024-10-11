From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipu6: update packages
Date: Fri, 11 Oct 2024 14:20:35 +0000
Message-ID: <347918.r2362874797@nixpkgs.nixlore.dev>
In-Reply-To: <347918@nixpkgs.nixlore.dev>
References: <347918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347918#pullrequestreview-2362874797
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can confirm this brings back video in Chromium. I'm ok with merging this once the comment is fixed. Nice job!

For completeness, firefox logs the following:

```
Okt 11 17:19:03 x1 pipewire[3065]: spa.v4l2: '/dev/video0' VIDIOC_REQBUFS Invalid argument
Okt 11 17:19:03 x1 pipewire[3065]: pw.port: 0x5628da3bfe40: negotiate buffers on node: -22 (Invalid argument)
Okt 11 17:19:03 x1 pipewire[3065]: pw.port: 0x5628da3bfe40: state ready -> error (can't negotiate buffers on port)
Okt 11 17:19:03 x1 pipewire[3065]: pw.link: (196.0.0 -> 211.0.0) allocating -> error (can't negotiate buffers on port) (error-ready)
```

Reviewed-by: flokli <flokli@users.noreply.github.com>
