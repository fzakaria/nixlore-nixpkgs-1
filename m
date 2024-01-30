From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memento: 1.2.1 -> 1.2.2
Date: Tue, 30 Jan 2024 10:14:37 +0000
Message-ID: <284904.c1916510558@nixpkgs.nixlore.dev>
In-Reply-To: <284904@nixpkgs.nixlore.dev>
References: <284904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284904#issuecomment-1916510558
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this fails on my machine probably due to nvidia+sway combo. Let's merge anyway
```
 ❯ results/memento/bin/memento 
Error from org.freedesktop.ScreenSaver "The name org.freedesktop.ScreenSaver was not provided by any .service files"
[destroyed object]: error 7: importing the supplied dmabufs failed
The Wayland connection experienced a fatal error: Protocol error
```
