From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] electron_31: init at 31.4.0, electron: bump default version to v31, electron-chromedriver_31: 31.3.0 -> 31.4.0
Date: Tue, 13 Aug 2024 11:08:45 +0000
Message-ID: <333907.c2285982055@nixpkgs.nixlore.dev>
In-Reply-To: <333907@nixpkgs.nixlore.dev>
References: <333907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333907#issuecomment-2285982055
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These builds are already failing on latest `nixos-unstable` (with `electron_30`):
- bilibili (hash mismatch)
- bitwarden-directory-connector https://hydra.nixos.org/build/269172640
- redisinsight (`ModuleNotFoundError: No module named 'distutils'`)
- threema-desktop https://hydra.nixos.org/build/269178821/nixlog/1
