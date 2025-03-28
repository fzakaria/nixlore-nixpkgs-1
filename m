From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.grug-far-nvim: init at 20250304
Date: Fri, 28 Mar 2025 20:44:07 +0000
Message-ID: <387099.c2762442948@nixpkgs.nixlore.dev>
In-Reply-To: <387099@nixpkgs.nixlore.dev>
References: <387099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387099#issuecomment-2762442948
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm still failing on darwin, for me... does the override need to be in `vimPlugins` set? Feels like something weird with `buildNeovimPlugin` or something..
