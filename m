From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trenchbroom
Date: Sat, 25 Nov 2023 16:23:25 +0000
Message-ID: <268274.c1826370354@nixpkgs.nixlore.dev>
In-Reply-To: <268274@nixpkgs.nixlore.dev>
References: <268274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268274#issuecomment-1826370354
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you running Wayland by any chance? I just hit this. Switching to X11 fixed it:
```
QT_QPA_PLATFORM=xcb trenchbroom
```
