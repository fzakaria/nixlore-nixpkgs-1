From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] protonvpn-gui: 1.12.0 -> 4.1.0-unstable-2023-10-25, protonvpn-gui_legacy: init at 1.12.0
Date: Tue, 21 Nov 2023 20:05:22 +0000
Message-ID: <267259.c1821602269@nixpkgs.nixlore.dev>
In-Reply-To: <267259@nixpkgs.nixlore.dev>
References: <267259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267259#issuecomment-1821602269
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I migrated everything to the latest commit and now the application does not work:

~The flatpak seems to work so maybe just use the same revisions for now https://github.com/flathub/com.protonvpn.www/blob/master/com.protonvpn.www.yml#L728C17-L728C57~

This really is a very messy release

**EDIT**: actually, nevermind, the latest flatpak is broken too `ModuleNotFoundError: No module named 'proton.vpn.core.reports'`
