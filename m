From: "foldfree" <foldfree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Krita GUI too small and glitchy
Date: Fri, 04 Oct 2024 07:48:53 +0000
Message-ID: <338504.c2393058214@nixpkgs.nixlore.dev>
In-Reply-To: <338504@nixpkgs.nixlore.dev>
References: <338504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338504#issuecomment-2393058214
X-GitHub-Login: foldfree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it could be an issue with xwayland and KDE?
Krita cannot be wayland native until the protocol gets color management.
i am using Krita on hyprland with a high dpi laptop,
to fix the scaling i run `echo "Xft.dpi: 192" | xrdb -merge` in the terminal.
