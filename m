From: "Detegr" <Detegr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vcv-rack 2.6.0: Fails to launch with segfault
Date: Sat, 31 May 2025 16:39:38 +0000
Message-ID: <393113.c2925419909@nixpkgs.nixlore.dev>
In-Reply-To: <393113@nixpkgs.nixlore.dev>
References: <393113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393113#issuecomment-2925419909
X-GitHub-Login: Detegr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`GLFW error 65550: X11: Platform not initialized` is, if I'm not mistaken, an error in upstream. `glfwInitHint(GLFW_PLATFORM, GLFW_PLATFORM_X11);` needs to be called in order for it to work correctly.
