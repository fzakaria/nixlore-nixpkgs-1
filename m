From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: 24.11 -> 25.02.5
Date: Tue, 20 May 2025 12:07:37 +0000
Message-ID: <392737.c2894165761@nixpkgs.nixlore.dev>
In-Reply-To: <392737@nixpkgs.nixlore.dev>
References: <392737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392737#issuecomment-2894165761
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Updated to 25.02.5, and updated the description.
> 
> I do get graphics issues with 25.02.5, i.e. I need to use software rendering as documented [here](https://docs.ankiweb.net/platform/linux/display-issues.html). I'm on the amdgpu driver (an RX 6700 XT) under wayland.
> 
> I'm kinda curious if other people get this too with this update, since if it's everyone we should probably dig deeper... and if it's just me, ah well, it's not like software rendering is too slow for me 😅

I've compile-tested and ran it. Couldn't see any issue. How do I know if software rendering is used?

Edit: Sorry, I should have looked on that site you linked. I've tested with OpenGL, Vulkan and software rendering and all wroked for me. I'm on Intel Core i7-8565U using iGPU with i915 graphics driver.
