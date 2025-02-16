From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: dark background
Date: Sun, 16 Feb 2025 20:43:50 +0000
Message-ID: <382543.c2661609720@nixpkgs.nixlore.dev>
In-Reply-To: <382543@nixpkgs.nixlore.dev>
References: <382543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382543#issuecomment-2661609720
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try with something like: 

```
GDK_BACKEND=x11 telegram-desktop
```

Also CC @K900
