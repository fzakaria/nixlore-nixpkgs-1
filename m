From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox browserpass broken in unstable
Date: Sat, 21 Oct 2023 19:53:09 +0000
Message-ID: <262600.c1773907672@nixpkgs.nixlore.dev>
In-Reply-To: <262600@nixpkgs.nixlore.dev>
References: <262600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262600#issuecomment-1773907672
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure I tried `programs.firefox.enable` and it didn't make a difference. I'll try again though to be sure, since it does seem like it should work...

In the mean time, I found the workaround of setting `nixpkgs.config.firefox.enableBrowserpass = true` directly.
