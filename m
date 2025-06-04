From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gg-jj: gtk error dispatching to wayland display
Date: Wed, 04 Jun 2025 15:50:46 +0000
Message-ID: <413937.c2940548783@nixpkgs.nixlore.dev>
In-Reply-To: <413937@nixpkgs.nixlore.dev>
References: <413937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413937#issuecomment-2940548783
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be worth it to either set:
- `WEBKIT_DISABLE_DMABUF_RENDERER=1`
- `__GL_THREADED_OPTIMIZATIONS=0 __NV_DISABLE_EXPLICIT_SYNC=1`

in some wrapper for tauri apps
