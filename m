From: "kintrix007" <kintrix007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc-bittorrent: init at 2.15.0
Date: Mon, 18 Mar 2024 16:47:59 +0000
Message-ID: <296950.c2004432899@nixpkgs.nixlore.dev>
In-Reply-To: <296950@nixpkgs.nixlore.dev>
References: <296950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296950#issuecomment-2004432899
X-GitHub-Login: kintrix007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What would be a nice way of adding this to VLC?

Initially I was thinking if overriding a supposed `plugins` attribute of the `vlc` package would be a good way of adding plugins, but not sure if that it the way to do it. Preferably there would be a way to add this plugin to VLC without having to specify a global `VLC_PLUGIN_PATH` separately from installing `vlc` and `vlc-bittorrent`.
