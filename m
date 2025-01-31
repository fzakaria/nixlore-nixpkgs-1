From: "luvcie" <luvcie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankama-launcher: init at 3.12.24
Date: Fri, 31 Jan 2025 04:31:05 +0000
Message-ID: <337438.c2626273946@nixpkgs.nixlore.dev>
In-Reply-To: <337438@nixpkgs.nixlore.dev>
References: <337438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337438#issuecomment-2626273946
X-GitHub-Login: luvcie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I encountered the same issue, for some reason you need to set the APPIMAGE env variable when launching the launcher for the first time, it works fine after that

I'm having the same issue. What do you set the env variable as?
As a test, when I put any location at the end of this command, it lets me load the launcher, but then it doesn't let me download Dofus.
```
export APPIMAGE=
```
