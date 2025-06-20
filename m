From: "Andy3153" <Andy3153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beammp-launcher: init at 2.4.0
Date: Fri, 20 Jun 2025 22:24:18 +0000
Message-ID: <413940.c2993042217@nixpkgs.nixlore.dev>
In-Reply-To: <413940@nixpkgs.nixlore.dev>
References: <413940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413940#issuecomment-2993042217
X-GitHub-Login: Andy3153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was working on the [same exact thing in a personal repo](https://github.com/Andy3153/my-nixpkgs/blob/1243bc018538b67056b951d52adda6993375b7ce/pkgs/beammp-launcher.nix), and I wanted to clean it up and upstream it after their root CA certificate problem was resolved, but you beat me to it. I was thinking, would it be wrong to create a .desktop file ourselves, with the `Terminal=True` property set?
