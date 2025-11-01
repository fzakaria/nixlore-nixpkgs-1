From: "gilest" <gilest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nvidia: intermittent suspend resume failure on proprietary drivers due to systemd freezing
Date: Sat, 01 Nov 2025 23:12:54 +0000
Message-ID: <371058.c3476948201@nixpkgs.nixlore.dev>
In-Reply-To: <371058@nixpkgs.nixlore.dev>
References: <371058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371058#issuecomment-3476948201
X-GitHub-Login: gilest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also had to set `SYSTEMD_SLEEP_FREEZE_USER_SESSIONS` to `false` to fix suspend with:

- 3060 Ti and proprietary drivers
- Cosmic DE with Wayland
