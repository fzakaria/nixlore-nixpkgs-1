From: "gou4shi1" <gou4shi1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat-uos: init at 1.0.0.238
Date: Sun, 07 Apr 2024 07:24:32 +0000
Message-ID: <293730.c2041348761@nixpkgs.nixlore.dev>
In-Reply-To: <293730@nixpkgs.nixlore.dev>
References: <293730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293730#issuecomment-2041348761
X-GitHub-Login: gou4shi1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Failed to input chinese with `fcitix-5` + `i3`
> 
> I have tried to fix this by adding `qt5compat` into dependency. Can you verify whether this fix works for you?

It was caused by the lack of `QT_IM_MODULE` in my `~/.profile`, I have fixed it, thanks.
