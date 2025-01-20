From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crusader: init at 0.3.2
Date: Mon, 20 Jan 2025 09:57:01 +0000
Message-ID: <374879.c2601941676@nixpkgs.nixlore.dev>
In-Reply-To: <374879@nixpkgs.nixlore.dev>
References: <374879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374879#issuecomment-2601941676
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It probably needs extra dependencies for wayland:
```
❯ ./crusader-x86_64-linux/bin/crusader-gui
Failed to run GUI: winit EventLoopError: os error at /build/crusader-0.3.2-vendor/winit-0.29.15/src/platform_impl/linux/wayland/event_loop/mod.rs:80: The wayland library could not be loaded
```
