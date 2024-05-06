From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dolphin (Plasma 6) cannot compress files using context menu
Date: Mon, 06 May 2024 12:05:34 +0000
Message-ID: <308540.c2095860269@nixpkgs.nixlore.dev>
In-Reply-To: <308540@nixpkgs.nixlore.dev>
References: <308540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308540#issuecomment-2095860269
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know about .tar.gz or .zip but I had the same issue with .rar or .7z files. After installing unrar and p7zip it got fixed. Could this be the same  issue?
What plugins do you see in `Settings > Configure Ark > Plugins` ?

Opening ark from a nix-shell should also work if you want to test it faster.
