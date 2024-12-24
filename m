From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wsjtz: init at 2.7.0-rc7-1.43
Date: Tue, 24 Dec 2024 17:28:18 +0000
Message-ID: <367971.c2561307239@nixpkgs.nixlore.dev>
In-Reply-To: <367971@nixpkgs.nixlore.dev>
References: <367971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367971#issuecomment-2561307239
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi [scd31](https://github.com/scd31)

You need to set your package in `nixpkgs/pkgs/by-name/ws/`
Also [pkgs/top-level/all-packages.nix](https://github.com/NixOS/nixpkgs/pull/367971/files#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22) is not needed now.
And last point you need to rename your commit `wsjtz: init at 2.7.0-rc7-1.43`

Best Regards
