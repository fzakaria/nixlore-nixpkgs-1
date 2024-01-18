From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg: enable vulkan video by default
Date: Thu, 18 Jan 2024 08:52:59 +0000
Message-ID: <281631.c1898049176@nixpkgs.nixlore.dev>
In-Reply-To: <281631@nixpkgs.nixlore.dev>
References: <281631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281631#issuecomment-1898049176
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: Error on my end, skip reading this.

Hm, your command doesn't work for me on Mesa 23.3.3:

```
Device creation failed: -12.
Failed to set value 'vulkan=vk:0' for option 'init_hw_device': Cannot allocate memory
Error parsing global options: Cannot allocate memory
```

Another aspect to consider is closure size.
