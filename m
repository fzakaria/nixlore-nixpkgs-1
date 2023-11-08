From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flightgear: 2020.3.18 -> 2020.3.19 + clean up
Date: Wed, 08 Nov 2023 19:20:10 +0000
Message-ID: <266003.c1802506047@nixpkgs.nixlore.dev>
In-Reply-To: <266003@nixpkgs.nixlore.dev>
References: <266003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266003#issuecomment-1802506047
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In what sense do you call the desktop item unnecessary?

sorry I should have made it more obvious.

upstream already includes desktop item ( don't know since when )

I trimmed out the output
```
cat ./result/share/applications/org.flightgear.FlightGear.desktop 
Exec=fgfs --launcher
Icon=flightgear
```

also 
```
 ls result/share/icons/hicolor/
128x128  16x16  22x22  24x24  32x32  48x48  64x64  scalable
```

upstream already includes desktop item, that has translations, launches fgfs with launcher, and already ships with high res icons ( good enough for gnome )

I was always wondering why we had two launchers. 
https://github.com/FlightGear/flightgear/blame/cf4801e11c5b69b107f87191584eefda3c5a9b26/package/org.flightgear.FlightGear.desktop#L4

They only added launcher 6 years ago,  nixpkgs launcher and that icon were  added 10 years ago
