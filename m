From: "aidanmaney" <aidanmaney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamescope cannot be used to launch Steam games
Date: Thu, 31 Oct 2024 07:36:35 +0000
Message-ID: <351516.c2449222161@nixpkgs.nixlore.dev>
In-Reply-To: <351516@nixpkgs.nixlore.dev>
References: <351516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351516#issuecomment-2449222161
X-GitHub-Login: aidanmaney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's probably fine. Is this GNOME on Wayland or X11? What does `ls /tmp/.X*` output?

Gnome on Wayland. Here's the output of that command (it's the same before and after I try to launch a game): 

```
/tmp/.X0-lock  /tmp/.X1024-lock  /tmp/.X1025-lock  /tmp/.X1-lock

/tmp/.X11-unix:
X0  X1  X1024  X1025

/tmp/.XIM-unix:
```
