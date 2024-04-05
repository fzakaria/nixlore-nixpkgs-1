From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Fri, 05 Apr 2024 03:12:02 +0000
Message-ID: <287923.c2038761983@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2038761983
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qbit taking on new config remains an issue even if its unable to remove / manipulate the file it should be reading on startup.
haven't had the time to narrow down what does and doesn't cause it to take on new config atm.
there also seems to be some insanely aggressive caching of the entire webui so simply replacing its source is ineffective
