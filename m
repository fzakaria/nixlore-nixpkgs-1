From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: winbox4: crashes on Wayland du to missing dependencies
Date: Wed, 21 May 2025 22:01:20 +0000
Message-ID: <408853.c2899352933@nixpkgs.nixlore.dev>
In-Reply-To: <408853@nixpkgs.nixlore.dev>
References: <408853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408853#issuecomment-2899352933
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, this works: `QT_QPA_PLATFORM=xcb NIXPKGS_ALLOW_UNFREE=1 nix run --impure nixpkgs#winbox4`
