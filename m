From: "affhp" <affhp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] find-my-device-server: init at 0.5.0-unstable-2024-07-17
Date: Sun, 28 Jul 2024 20:26:44 +0000
Message-ID: <326998.c2254635031@nixpkgs.nixlore.dev>
In-Reply-To: <326998@nixpkgs.nixlore.dev>
References: <326998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326998#issuecomment-2254635031
X-GitHub-Login: affhp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works.
In my testing, it required `-d` flag to pass a writable data directory (e.g. `./data`) to fmdserver, and `$out/share/find-my-device-server` have to be symlinked with name `web` under the data directory to work (e.g. `ln -s /nix/store/LONGHASH-find-my-device-server-0.5.0-unstable-2024-07-17/share/find-my-device-server ./data/web`)
