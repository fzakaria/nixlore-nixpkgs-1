From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME's Search Result for Settings app is broken
Date: Wed, 18 Oct 2023 04:51:18 +0000
Message-ID: <261679.c1767636345@nixpkgs.nixlore.dev>
In-Reply-To: <261679@nixpkgs.nixlore.dev>
References: <261679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261679#issuecomment-1767636345
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schuelermine "Mouse and Touchpad" works for me when I open the settings app via the first two methods. It also works when I try:
```console
nix run nixpkgs#gnome.gnome-control-center
```

And then choose the "Mouse and Touchpad" options. I'm on NixOS Unstable, btw.
