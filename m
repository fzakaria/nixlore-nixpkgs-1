From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surreal-engine: init at 2024-11-08
Date: Mon, 04 Nov 2024 16:54:28 +0000
Message-ID: <337069.c2455223110@nixpkgs.nixlore.dev>
In-Reply-To: <337069@nixpkgs.nixlore.dev>
References: <337069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337069#issuecomment-2455223110
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to handle the UT99 setup on an x86_64 machine & copy over the resulting `UnrealTournament` directory. The initial dialogue window was a solid colour when using SDL's wayland backend, but pressing enter works - with the x11 backend the dialogue works under xwayland, but the game segfaults almost instantly. So aarch64 & Wayland is likely not the best setup to test this, but it's *my* setup. :smile:

I assume it tries to force fullscreen & a resolution change, that doesn't work with my compositor. And Vulkan is not supported by my SoC, so the rendering is *really* slow. But it seems to work?

![20241104_17h31m07s_grim](https://github.com/user-attachments/assets/13d6f152-7f2f-4f8d-b211-19d6ed9d590d)

Will try this on a more normal setup.
