From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/smokeping: do homedir management with systemd.tmpfiles
Date: Sat, 03 Aug 2024 18:40:10 +0000
Message-ID: <332050.r2217167692@nixpkgs.nixlore.dev>
In-Reply-To: <332050@nixpkgs.nixlore.dev>
References: <332050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332050#pullrequestreview-2217167692
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @pacien noted in https://github.com/NixOS/nixpkgs/pull/331465#issuecomment-2265944696, we may want to use systemd service config for cache file, but at least this PR can serve as a point of discussion.
