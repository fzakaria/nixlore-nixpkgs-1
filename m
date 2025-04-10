From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.grug-far-nvim: init at 20250304
Date: Thu, 10 Apr 2025 13:28:12 +0000
Message-ID: <387099.c2793004019@nixpkgs.nixlore.dev>
In-Reply-To: <387099@nixpkgs.nixlore.dev>
References: <387099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387099#issuecomment-2793004019
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

think you need to remove name from `vim-plugin-names`, otherwise vim plugin script will throw error about it being in luaPackages
