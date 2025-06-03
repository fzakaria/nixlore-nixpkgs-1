From: "dzpao" <dzpao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat-uos: Fix icon missing on GNOME
Date: Tue, 03 Jun 2025 10:59:48 +0000
Message-ID: <413506.c2934693059@nixpkgs.nixlore.dev>
In-Reply-To: <413506@nixpkgs.nixlore.dev>
References: <413506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413506#issuecomment-2934693059
X-GitHub-Login: dzpao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried creating a `~/.local/share/applications/wechat.desktop` locally and added the line `StartupWMClass=wechat` to it with reference to your patch, and then I do see locally that the icon is now correct. ✅

❌ **However, when I open the link in wechat, it creates a wechat browser window, which still has the same problem.**

Since I'm not familiar with GNOME, I'm not sure if I can achieve the same result as your patch, but I just wanted to warn you that the patch might not be complete enough.

✅ The window created when viewing images in WeChat all the time is correct.

@pokon548
