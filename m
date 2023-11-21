From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xclicker: init at 1.5.0
Date: Tue, 21 Nov 2023 22:36:35 +0000
Message-ID: <269031.c1821809539@nixpkgs.nixlore.dev>
In-Reply-To: <269031@nixpkgs.nixlore.dev>
References: <269031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269031#issuecomment-1821809539
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do get the following crash when clicking the `settings` button:
> ...

Yeah, sorry, I didn't check the settings button.
It turns out I missed `wrapGAppsHook`, that made it work...
or it should have, but I found even more malloc size mistakes, so I updated the PR and the patch...
