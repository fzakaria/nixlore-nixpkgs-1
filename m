From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wechat-uos: Incorrect window instance icon in GNOME Dock and Alt+Tab switcher
Date: Tue, 03 Jun 2025 06:27:09 +0000
Message-ID: <413491.c2933692991@nixpkgs.nixlore.dev>
In-Reply-To: <413491@nixpkgs.nixlore.dev>
References: <413491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413491#issuecomment-2933692991
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thanks for the prompt response. So is there any information that can be referenced or a temporary workaround fix?
> 
> Maybe add `StartupWMClass=wechat` in desktop entry will do the trick. But I haven't tested it on my computer yet, I'm still working on other projects for now.

Tested on my laptop and it deed seems to fix this problem. Pr incoming.

![Image](https://github.com/user-attachments/assets/a36aaa91-94dc-4d67-be98-10927460fae5)
