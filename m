From: "LupertEverett" <LupertEverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surreal-engine: init at 2024-11-08
Date: Fri, 08 Nov 2024 20:27:30 +0000
Message-ID: <337069.c2465696872@nixpkgs.nixlore.dev>
In-Reply-To: <337069@nixpkgs.nixlore.dev>
References: <337069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337069#issuecomment-2465696872
X-GitHub-Login: LupertEverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> …I think the issue is [the global WaylandDisplayWindow::s_waylandDisplay variable at the start of /Thirdparty/ZWidget/src/window/wayland/wayland_display_window.cpp](https://github.com/dpjudas/SurrealEngine/blob/7c16d0973307f501fe6765300bfff354d881a7b7/Thirdparty/ZWidget/src/window/wayland/wayland_display_window.cpp#L7), since that always requires running wayland::display_t() on startup no matter what backend gets selected later.

Can you give it a try again when you have time, it should be fixed now.
