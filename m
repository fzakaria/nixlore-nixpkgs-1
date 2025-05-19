From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_47_=E2=86=92_48?=
Date: Mon, 19 May 2025 23:38:26 +0000
Message-ID: <386514.c2892515165@nixpkgs.nixlore.dev>
In-Reply-To: <386514@nixpkgs.nixlore.dev>
References: <386514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386514#issuecomment-2892515165
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Do you know if it worked on 47? I am not aware of anything changing related to that.

I was looking into it last week and suspect that orca is not on `PATH` for some reason, wondering if hardcoding an absolute path in `${gdm}/share/gdm/greeter/autostart/orca-autostart.desktop` would help.
