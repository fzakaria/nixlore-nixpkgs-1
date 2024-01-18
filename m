From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg: enable vulkan video by default
Date: Thu, 18 Jan 2024 09:56:27 +0000
Message-ID: <281631.c1898152931@nixpkgs.nixlore.dev>
In-Reply-To: <281631@nixpkgs.nixlore.dev>
References: <281631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281631#issuecomment-1898152931
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, your command doesn't work for me on Mesa 23.3.3:
> 
> ```
> Device creation failed: -12.
> Failed to set value 'vulkan=vk:0' for option 'init_hw_device': Cannot allocate memory
> Error parsing global options: Cannot allocate memory
> ```
> 
> Another aspect to consider is closure size.

If you haven't tried already, can you try with something in h264? Vulkan video currently only supports h264, h265 and av1(experminental), and only if you gpu supports them.
