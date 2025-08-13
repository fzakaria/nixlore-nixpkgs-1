From: "Detegr" <Detegr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vcv-rack 2.6.0: Fails to launch with segfault
Date: Wed, 13 Aug 2025 20:36:27 +0000
Message-ID: <393113.c3185681808@nixpkgs.nixlore.dev>
In-Reply-To: <393113@nixpkgs.nixlore.dev>
References: <393113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393113#issuecomment-3185681808
X-GitHub-Login: Detegr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately `env -u WAYLAND_DISPLAY Rack` doesn't work on my Gnome + Wayland setup 😢

I'm quite sure patching in the fix I mentioned earlier: `glfwInitHint(GLFW_PLATFORM, GLFW_PLATFORM_X11);` to a proper location will work on Gnome as well.
