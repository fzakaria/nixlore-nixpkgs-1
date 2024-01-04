From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vesktop: Unable to screenshare on Wayland
Date: Thu, 04 Jan 2024 20:10:56 +0000
Message-ID: <277230.c1877698054@nixpkgs.nixlore.dev>
In-Reply-To: <277230@nixpkgs.nixlore.dev>
References: <277230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277230#issuecomment-1877698054
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i don't use hyprland myself, but according to the hyprland [wiki](https://wiki.hyprland.org/Useful-Utilities/Hyprland-desktop-portal/) their fork of wlroots implementation is not required. however considering this line, it might not be the best choice:

> You don’t need XDPH. Hyprland will work with XDPW, but XDPH has more features, like e.g. window sharing.

i would still recommend trying it though with full screen sharing (since i'm assuming it's only window sharing that's missing as that's not mentioned, correct me if i'm wrong), as that could help us confirm if this is a bug in hyprland's implementation rather than vesktop or electron
