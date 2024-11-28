From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modrinth doesn't launch on unstable channel
Date: Thu, 28 Nov 2024 16:26:47 +0000
Message-ID: <359820.c2506471192@nixpkgs.nixlore.dev>
In-Reply-To: <359820@nixpkgs.nixlore.dev>
References: <359820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359820#issuecomment-2506471192
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Integrated graphics is one solution (as Mesa shouldn't be affected by this), but you may also be able to set `WEBKIT_DISABLE_DMABUF_RENDERER=1` and/or `WEBKIT_DISABLE_COMPOSITING_MODE=1` to fix it. See https://github.com/tauri-apps/tauri/issues/9394 and https://github.com/tauri-apps/tauri/issues/9304 as well
