From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc-bittorrent: init at 2.15.0
Date: Mon, 18 Mar 2024 17:20:12 +0000
Message-ID: <296950.r1943719791@nixpkgs.nixlore.dev>
In-Reply-To: <296950@nixpkgs.nixlore.dev>
References: <296950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296950#pullrequestreview-1943719791
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As for your `VLC_PLUGIN_PATH` question, I think the usual way to deal with such things is to have `vlc-unwrapped` and `vlc` packages (e.g: `mpv` and its scripts).

This could be done in an other PR, in the future.
