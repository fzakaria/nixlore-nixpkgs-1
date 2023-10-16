From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] budgiePlugins.budgie-media-player-applet: init at 1.0.0-unstable-2023-12-31
Date: Mon, 16 Oct 2023 18:53:47 +0000
Message-ID: <261152.c1765094859@nixpkgs.nixlore.dev>
In-Reply-To: <261152@nixpkgs.nixlore.dev>
References: <261152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261152#issuecomment-1765094859
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reduce it to just setting `pygobject3` in `PYTHONPATH`, if I do so in the applet itself it fails to import the library.
