From: "fin444" <fin444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlyoffice-bin_latest: 7.4.1 -> 7.5.1, improve inclusion of noto fonts
Date: Sat, 21 Oct 2023 14:02:01 +0000
Message-ID: <262126.c1773800504@nixpkgs.nixlore.dev>
In-Reply-To: <262126@nixpkgs.nixlore.dev>
References: <262126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262126#issuecomment-1773800504
X-GitHub-Login: fin444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny are you using a wlroots-based window manager? If so, this is an upstream bug. The package has been broken up into `onlyoffice-bin` (working on wlroots, outdated) and `onlyoffice-bin_latest` (broken on wlroots, up to date).
