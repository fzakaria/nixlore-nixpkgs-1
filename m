From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Protonup-qt does not start
Date: Sat, 08 Jun 2024 14:58:18 +0000
Message-ID: <316005.c2156066578@nixpkgs.nixlore.dev>
In-Reply-To: <316005@nixpkgs.nixlore.dev>
References: <316005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316005#issuecomment-2156066578
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe on Hyprland it's recommended to set QT_QPA_PLATFORM = "wayland;xcb". That will default to using QTs Wayland backend and fall back to X11.

Thanks for sharing the output, I'll have a look.
