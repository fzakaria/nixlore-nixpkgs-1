From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gg-jj: gtk error dispatching to wayland display
Date: Wed, 04 Jun 2025 15:42:08 +0000
Message-ID: <413937.c2940520921@nixpkgs.nixlore.dev>
In-Reply-To: <413937@nixpkgs.nixlore.dev>
References: <413937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413937#issuecomment-2940520921
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already upstream: https://github.com/tauri-apps/tauri/issues/10702

Sorry for not looking there first 😅 

The suggested workaround of `WEBKIT_DISABLE_DMABUF_RENDERER=1 gg` works :tada:
