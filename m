From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM: Can't login into plasma wayland sessions / sddm-helper exited with 1
Date: Sat, 10 Feb 2024 14:25:54 +0000
Message-ID: <287646.c1937019959@nixpkgs.nixlore.dev>
In-Reply-To: <287646@nixpkgs.nixlore.dev>
References: <287646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287646#issuecomment-1937019959
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check `journalctl --user plasma-kwin_wayland`
