From: "Atemo-C" <Atemo-C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/qt: `qt.platformTheme = "gtk2";` breaks qt6 programs (`pcmanfm-qt`, `telegram-desktop` and `keepassxc`) in a pure wayland environment
Date: Sun, 25 May 2025 19:27:03 +0000
Message-ID: <342115.c2908029708@nixpkgs.nixlore.dev>
In-Reply-To: <342115@nixpkgs.nixlore.dev>
References: <342115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342115#issuecomment-2908029708
X-GitHub-Login: Atemo-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountering the same issue as I am currently trying out `niri` on my laptop… How very annoying. I either get my QT apps half-working with broken theming for half of them, or nothing at all. Theming is a pain, QT theming is a pain, QT theming that matches GTK theme is a pain, under Wayland it's a pain, and with so much pain, I might as well open a bakery 🥖… Terrible "jokes" aside, is there any actual solution/hack/workaround to make things just consistent between GTK and QT apps on a pure-wayland system?
