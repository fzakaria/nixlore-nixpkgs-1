From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Wayland] Fcitx5 module should NOT set *_IM_MODULE env variables (likely same thing for IBus)
Date: Tue, 28 Nov 2023 14:58:17 +0000
Message-ID: <270432.c1830017095@nixpkgs.nixlore.dev>
In-Reply-To: <270432@nixpkgs.nixlore.dev>
References: <270432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270432#issuecomment-1830017095
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's why I pointed out the startup script from the plasma module.

I mean it's not a must (or even should, IMO) that you unset `QT_IM_MODULE` and `GTK_IM_MODULE` for the wayland session. The input method story is very complicated, with different applications/compositors/input methods supporting different protocols of varying compatibility and functionality. Setting these variables by default in most cases, won't worsen the situation. You may read https://fcitx-im.org/wiki/Using_Fcitx_5_on_Wayland for some background.
