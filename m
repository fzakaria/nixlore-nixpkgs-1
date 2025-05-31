From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-tauri: init at 2.25.3
Date: Sat, 31 May 2025 05:33:01 +0000
Message-ID: <398998.c2924362726@nixpkgs.nixlore.dev>
In-Reply-To: <398998@nixpkgs.nixlore.dev>
References: <398998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398998#issuecomment-2924362726
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [ ]  nvidia drivers problem on wayland: crashes on start unless you give it `WEBKIT_DISABLE_COMPOSITING_MODE=1` environment variable

Do you know if there's an upstream issue for this somewhere?
And should I set `WEBKIT_DISABLE_COMPOSITING_MODE=1` or not because of the performance loss.
I could also imagine adding a small wrapper around the executable that always prints something like

> Try setting WEBKIT_DISABLE_COMPOSITING_MODE=1 if deltachat-tauri crashes on Wayland using Nvidia hardware.

Or maybe there's a way for deltachat-tauri to detect this?
Does this not happen if deltachat-tauri is built using other methods?
