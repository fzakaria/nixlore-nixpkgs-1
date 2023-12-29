From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam games fail to launch
Date: Fri, 29 Dec 2023 21:43:48 +0000
Message-ID: <276755.c1872351959@nixpkgs.nixlore.dev>
In-Reply-To: <276755@nixpkgs.nixlore.dev>
References: <276755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276755#issuecomment-1872351959
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r3n3gad3p3arl Good find! I was doing something similar,

```diff
- windowManager.command = "dbus-launch --exit-with-x11 i3"; 
+ windowManager.command = "i3"; 
```

did the trick for me.
