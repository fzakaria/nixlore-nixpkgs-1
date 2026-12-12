From: "KingRocco21" <KingRocco21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] COSMIC stable 1.8.0
Date: Sat, 12 Dec 2026 17:57:08 +0000
Message-ID: <562003.c7656946261@nixpkgs.nixlore.dev>
In-Reply-To: <562003@nixpkgs.nixlore.dev>
References: <562003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562003#issuecomment-7656946261
X-GitHub-Login: KingRocco21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even if it does have exclusive features, I'm not sure a power daemon focused on one manufacturer's hardware makes sense as a default on NixOS.

cosmic-comp does make use of system76-power, as shown [here](https://github.com/pop-os/cosmic-comp/blob/master/src/dbus/power.rs). Since cosmic-comp isn’t hardware-specific, this makes me think that system76-power is actually meant to work an any hardware. You should still report the bug to system76-power though.
