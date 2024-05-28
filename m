From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: fix evaluation failure when `fonts.packages` contains path
Date: Tue, 28 May 2024 16:32:25 +0000
Message-ID: <315149.c2135678227@nixpkgs.nixlore.dev>
In-Reply-To: <315149@nixpkgs.nixlore.dev>
References: <315149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315149#issuecomment-2135678227
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A more compromise solution would be to add a `programs.steam.fonts.forceSearchAnywhere` option, but I don't think this is really necessary.
