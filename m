From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: add missing glib-networking dependency
Date: Sat, 21 Sep 2024 17:47:12 +0000
Message-ID: <315104.c2365266765@nixpkgs.nixlore.dev>
In-Reply-To: <315104@nixpkgs.nixlore.dev>
References: <315104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315104#issuecomment-2365266765
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should be a new problem, not related to your fix.
> 
> The autostart is added from the Telegram settings: Advanced -> Launch Telegram when system starts

I see, the problem is the generated autostart entry points to the unwrapped binary.
