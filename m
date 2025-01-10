From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: #365711 causes EGL to break in sway when using nvidia
Date: Fri, 10 Jan 2025 13:40:41 +0000
Message-ID: <371697.c2582737781@nixpkgs.nixlore.dev>
In-Reply-To: <371697@nixpkgs.nixlore.dev>
References: <371697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371697#issuecomment-2582737781
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Guess I found your issue, if you haven't already fixed it yourself. Couldn't find an issue created by you so I'll reply here, you are using the beta packages maybe try using the latest and see if that works. Maybe egl is just broken in the beta package currently

I created an issue at #372135 . I mentioned there that i also tried closed driver 550 with no change.
