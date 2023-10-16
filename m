From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] budgiePlugins.budgie-media-player-applet: init at 1.0.0-unstable-2023-12-31
Date: Mon, 16 Oct 2023 15:16:54 +0000
Message-ID: <261152.c1764719753@nixpkgs.nixlore.dev>
In-Reply-To: <261152@nixpkgs.nixlore.dev>
References: <261152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261152#issuecomment-1764719753
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, I don't really involve in python ecosystem, it is unclear to me what might happen on *any python stuff* that runs on the desktop when setting `PYTHONPATH` in a desktop package (I feel like I might try `patchPythonScript` in the plugin packages if possible, but I really haven't checked how budgie python plugins work here) :thinking:
