From: "vorporeal" <vorporeal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: enabled wayland support
Date: Tue, 23 Apr 2024 21:32:48 +0000
Message-ID: <301944.c2073494226@nixpkgs.nixlore.dev>
In-Reply-To: <301944@nixpkgs.nixlore.dev>
References: <301944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301944#issuecomment-2073494226
X-GitHub-Login: vorporeal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Warp developer here - we don't recommend using `WARP_ENABLE_WAYLAND`, as we're still working on addressing stability/correctness issues (e.g.: windows not rendering) when using Wayland (vs. XWayland).

A bug caused in the most recent Warp release caused native Wayland support to be enabled for all users - https://github.com/warpdotdev/Warp/issues/4810 makes it clear that there are still issues for us to address.
