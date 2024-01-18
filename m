From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: enable vulkan in small variant
Date: Thu, 18 Jan 2024 11:05:35 +0000
Message-ID: <281753.c1898266872@nixpkgs.nixlore.dev>
In-Reply-To: <281753@nixpkgs.nixlore.dev>
References: <281753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281753#issuecomment-1898266872
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, hold on I'm getting this error for some reason:

```
[AVHWDeviceContext @ 0xdde280] Unable to open the libvulkan library!
Device creation failed: -1313558101.
Failed to set value 'vulkan=vk:0' for option 'init_hw_device': Unknown error occurred
Error parsing global options: Unknown error occurred
```

It works in ffmpeg-full of the same revision.
