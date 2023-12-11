From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpvScripts.buildLua: Strip `mpv-` from `pname` when inferring `scriptName`
Date: Mon, 11 Dec 2023 22:06:27 +0000
Message-ID: <270916.c1850967334@nixpkgs.nixlore.dev>
In-Reply-To: <270916@nixpkgs.nixlore.dev>
References: <270916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270916#issuecomment-1850967334
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. The motivation to be (seemingly) inconsistent with the `mpv[_-]` prefix was, for me, to follow whatever the upstream packaged called itself, but I'm not against dropping it in all cases. The only issue I can see is if somebody makes an mpv script called e.g. `playlistmanager`, but I'm sure we can find another way to disambiguate in that case.
