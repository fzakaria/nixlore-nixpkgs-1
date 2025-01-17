From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flatpak: 1.14.10 -> 1.16.0
Date: Fri, 17 Jan 2025 09:45:13 +0000
Message-ID: <373891.c2597833509@nixpkgs.nixlore.dev>
In-Reply-To: <373891@nixpkgs.nixlore.dev>
References: <373891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373891#issuecomment-2597833509
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems this has been reported in https://github.com/flatpak/flatpak/issues/4051 with prior versions, so it might not be an issue with this bump specifically?

Could you re-run it with `-v -v` for more verbose logging? I would also make sure all of SteamTinkerLaunch's processes are closed (this was suggested [here](https://github.com/flatpak/flatpak/issues/4051#issuecomment-1665108811)), and maybe try updating individual apps aside from `com.valvesoftware.Steam.Utility.steamtinkerlaunch`
