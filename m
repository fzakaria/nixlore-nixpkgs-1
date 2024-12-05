From: "YooLc" <YooLc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace `--enable-wayland-ime` with `--enable-wayland-ime=true` for the arguments to properly work
Date: Thu, 05 Dec 2024 16:01:08 +0000
Message-ID: <361341.c2520749807@nixpkgs.nixlore.dev>
In-Reply-To: <361341@nixpkgs.nixlore.dev>
References: <361341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361341#issuecomment-2520749807
X-GitHub-Login: YooLc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a newbie to Electron and nix, I had no idea that such a solution existed.😇 I would like to leave this to you or others in case yours is the best solution as I have no more energy to open another PR. (Maybe my Python scripts in the description can be utilized.)

No worry, the current patch is good enough, because it could cover cases where the .nix script doesn't use makeWrapper 🤝
