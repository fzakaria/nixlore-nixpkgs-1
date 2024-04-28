From: "Andreas02-dev" <Andreas02-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui: timeout
Date: Sun, 28 Apr 2024 13:29:52 +0000
Message-ID: <307462.c2081485886@nixpkgs.nixlore.dev>
In-Reply-To: <307462@nixpkgs.nixlore.dev>
References: <307462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307462#issuecomment-2081485886
X-GitHub-Login: Andreas02-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's `1.46.0`; that's the only NM in current Nixpkgs.

Gotcha, that might be the issue. As quoted in https://github.com/NixOS/nixpkgs/pull/302011#issuecomment-2066805627 , ProtonVPN uses a NetworkManager Connection property that's introduced in NetworkManager 1.46, which is in NixOS Unstable and will be used with Gnome 46 when that releases on NixOS.

Could you try to switch to Unstable for NetworkManager and see if that works for you?
