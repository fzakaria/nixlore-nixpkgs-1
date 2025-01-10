From: "v3rm1n0" <v3rm1n0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: #365711 causes EGL to break in sway when using nvidia
Date: Fri, 10 Jan 2025 10:54:00 +0000
Message-ID: <371697.c2582417219@nixpkgs.nixlore.dev>
In-Reply-To: <371697@nixpkgs.nixlore.dev>
References: <371697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371697#issuecomment-2582417219
X-GitHub-Login: v3rm1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Remember that nvidia, in its current state, doesnt perform well with wayland could be a driver related issue too
> 
> 
> 
> True. But eglinfo worked fine under arch Linux. I don't think I'm missing anything tho

Guess I found your issue, if you haven't already fixed it yourself. Couldn't find an issue created by you so I'll reply here, you are using the beta packages maybe try using the latest and see if that works. Maybe egl is just broken in the beta package currently
