From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `digikam` won't start with `QT_QPA_PLATFORM=wayland` anymore
Date: Wed, 07 Aug 2024 13:20:20 +0000
Message-ID: <332981.c2273459908@nixpkgs.nixlore.dev>
In-Reply-To: <332981@nixpkgs.nixlore.dev>
References: <332981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332981#issuecomment-2273459908
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, does that mean that Qt 6 applications don’t work with Wayland out of the box? 🤔

Well they do work, they will just run in an X window rather than native Wayland.
