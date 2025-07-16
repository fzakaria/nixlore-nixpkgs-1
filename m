From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3: Creates empty folder ~/.config/i3 on bootup, causing ~/.i3 to be ignored
Date: Wed, 16 Jul 2025 10:54:07 +0000
Message-ID: <394083.c3078022119@nixpkgs.nixlore.dev>
In-Reply-To: <394083@nixpkgs.nixlore.dev>
References: <394083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394083#issuecomment-3078022119
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, closing this since this is not our bug. Another alternative would be to just use `~/.config/i3` as configuration directory you populate in your activation script. The activation script runs before the systemd services are started, so it is guaranteed to run before i3.
