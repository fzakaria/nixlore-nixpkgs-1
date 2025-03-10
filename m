From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Mon, 10 Mar 2025 21:17:15 +0000
Message-ID: <287923.c2711862091@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2711862091
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's nice to hear. I just extended the `serverConfig` option example with your vuetorrent path. Might be useful for others. The PR is here: https://github.com/fsnkty/nixpkgs/pull/2.

As for the permissions I think it depends on your situation. One way would indeed be to add your user to the qbittorrent group. However I think you'd still get permission denied errors as `${cfg.profileDir}/qBittorrent/` has 700 permissions. Maybe It would make more sense to make it 750?
