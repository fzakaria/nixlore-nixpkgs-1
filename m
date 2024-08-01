From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: refactor the unfree variant
Date: Thu, 01 Aug 2024 18:28:03 +0000
Message-ID: <331355.c2263703528@nixpkgs.nixlore.dev>
In-Reply-To: <331355@nixpkgs.nixlore.dev>
References: <331355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331355#issuecomment-2263703528
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed the tests are waiting to run on darwin, however this package shouldn't be available on darwin since upstream don't (yet) support it.

The package does define `meta.platforms = lib.platforms.linux`.

Is that a packaging issue on my end, or do the tests always queue for all systems?
