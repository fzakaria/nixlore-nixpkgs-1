From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brave: no hardware acceleration for nvidia
Date: Tue, 29 Apr 2025 20:55:41 +0000
Message-ID: <401907.c2840223915@nixpkgs.nixlore.dev>
In-Reply-To: <401907@nixpkgs.nixlore.dev>
References: <401907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401907#issuecomment-2840223915
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't confirm. Hardware acceleration working for me at least. GL implentation: `(gl=egl-angle,angle=opengl)` Brave 135.0.7. Linux kernel 6.14.4, nvidia 575.51.02.
`--use-gl=egl` will break hardware acceleration. I'm not sure if this is NixOS issue, or `use-gl=egl` just not working with nvidia atm. 
`--enable-features=Vulkan,VulkanFromANGLE,DefaultANGLEVulkan` also not working with wayland + it will break video player from my testing.
