From: "OctoRocket" <OctoRocket@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vcv-rack 2.6.0: Fails to launch with segfault
Date: Sun, 31 Aug 2025 17:00:39 +0000
Message-ID: <393113.c3240275912@nixpkgs.nixlore.dev>
In-Reply-To: <393113@nixpkgs.nixlore.dev>
References: <393113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393113#issuecomment-3240275912
X-GitHub-Login: OctoRocket
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm quite sure patching in the fix I mentioned earlier: `glfwInitHint(GLFW_PLATFORM, GLFW_PLATFORM_X11);` to a proper location will work on Gnome as well.

I'm also having this issue on KDE with Wayland. What is the best way to patch  `glfwInitHint(GLFW_PLATFORM, GLFW_PLATFORM_X11);` in?
