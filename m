From: "xerydian" <xerydian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vcv-rack 2.6.0: Fails to launch with segfault
Date: Wed, 13 Aug 2025 14:17:04 +0000
Message-ID: <393113.c3184122450@nixpkgs.nixlore.dev>
In-Reply-To: <393113@nixpkgs.nixlore.dev>
References: <393113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393113#issuecomment-3184122450
X-GitHub-Login: xerydian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately `env -u WAYLAND_DISPLAY Rack` doesn't work on my Gnome + Wayland setup 😢
Same "GLFW error 65550: X11: Platform not initialized" error...
