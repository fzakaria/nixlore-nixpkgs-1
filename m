From: "gilest" <gilest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plexamp: fails to launch (wayland, nvidia)
Date: Tue, 05 Aug 2025 22:26:15 +0000
Message-ID: <400425.c3156821888@nixpkgs.nixlore.dev>
In-Reply-To: <400425@nixpkgs.nixlore.dev>
References: <400425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400425#issuecomment-3156821888
X-GitHub-Login: gilest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was experiencing the same with `environment.sessionVariables.NIXOS_OZONE_WL = "1";`

Also on Nvidia and with Cosmic DE

Have been using a custom `.desktop` entry with `--disable-gpu` as a workaround

Without `NIXOS_OZONE_WL=1` it launches without issue
