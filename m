From: "CrackTC" <CrackTC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: add commandLineArgs
Date: Mon, 17 Jun 2024 15:04:10 +0000
Message-ID: <319539.c2173658910@nixpkgs.nixlore.dev>
In-Reply-To: <319539@nixpkgs.nixlore.dev>
References: <319539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319539#issuecomment-2173658910
X-GitHub-Login: CrackTC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the flags are electron-related, why not adding them to electron directly?

Mainly because the flags passed to electron might vary from application to application. In my use case, some apps work on wayland by passing flags like `--enable-features=UseOzonePlatform` and `--ozone-platform=wayland`. Some apps may need `--disable-gpu` to work properly, while some apps won't work on wayland at all. I'm not sure if this is the best way to do it, but imo adding an argument to specific apps is more straightforward.
