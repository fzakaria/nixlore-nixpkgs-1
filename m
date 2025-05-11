From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "code-cursor: use chromium's inbuilt x11wayland renderer by default"
Date: Sun, 11 May 2025 17:25:50 +0000
Message-ID: <406148.c2870017856@nixpkgs.nixlore.dev>
In-Reply-To: <406148@nixpkgs.nixlore.dev>
References: <406148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406148#issuecomment-2870017856
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging this. If any user face this issue, please disable running on Wayland, by unsetting `NIXOS_OZONE_WL`.

`NIXOS_OZONE_WL`'s whole purpose is to force the Wayland backend, if it's not working as intended, it should not be set as a temporal workaround.
