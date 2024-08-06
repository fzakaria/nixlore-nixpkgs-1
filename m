From: "MatthewCash" <MatthewCash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Betterbird not minimizing to system tray
Date: Tue, 06 Aug 2024 02:15:42 +0000
Message-ID: <268383.c2270236817@nixpkgs.nixlore.dev>
In-Reply-To: <268383@nixpkgs.nixlore.dev>
References: <268383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268383#issuecomment-2270236817
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Very odd though because on my Arch system I use Wayland as well, but it works just fine. I suppose the betterbird AUR maintainer must've added a similar environment variable as a workaround.

We explicitly enable wayland for Mozilla applications, the AUR package probably does not.

https://github.com/NixOS/nixpkgs/blob/af3a3d81145a0eed6e6e690cfacf5b301aaa32db/pkgs/applications/networking/browsers/firefox/wrapper.nix#L326
