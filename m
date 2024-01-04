From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fcitx5: allow using the wayland frontend instead of the fcitx5 one
Date: Thu, 04 Jan 2024 21:10:06 +0000
Message-ID: <278765.c1877764155@nixpkgs.nixlore.dev>
In-Reply-To: <278765@nixpkgs.nixlore.dev>
References: <278765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278765#issuecomment-1877764155
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For QT_IM_MODULE, as for now QT can only use its own text-input-v{2,4}, which is only supported by KWin. Which means, under KDE you should unset it, but under other desktop, you will need to set it to QT_IM_MODULE=fcitx.

Should there be a way to use `QT_IM_MODULE=fcitx` without `GTK_IM_MODULE=fcitx`?
