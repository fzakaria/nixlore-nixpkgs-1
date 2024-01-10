From: "barab-i" <barab-i@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swayosd: New version isn't backwards compatible and doesn't work out of the box
Date: Wed, 10 Jan 2024 20:30:38 +0000
Message-ID: <280041.c1885672842@nixpkgs.nixlore.dev>
In-Reply-To: <280041@nixpkgs.nixlore.dev>
References: <280041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280041#issuecomment-1885672842
X-GitHub-Login: barab-i
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to start server:
```
swayosd-server &
```

binding example for sway:
```
bindsym XF86AudioRaiseVolume exec swayosd-client --output-volume raise
```
[More info](https://github.com/ErikReider/SwayOSD#usage)
