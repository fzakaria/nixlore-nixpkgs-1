From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_mattermost_8.1.10_=E2=86=92_9.5.1?=
Date: Mon, 26 Feb 2024 14:38:45 +0000
Message-ID: <291409.c1964301844@nixpkgs.nixlore.dev>
In-Reply-To: <291409@nixpkgs.nixlore.dev>
References: <291409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291409#issuecomment-1964301844
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But perhaps it would be an option to define the `mmctl` package as an override / variant of the `mattermost` package, so there's no doubled effort in maintaining / updating them?

[`grafana-loki`](https://github.com/NixOS/nixpkgs/blob/73de017ef2d18a04ac4bfd0c02650007ccb31c2a/pkgs/servers/monitoring/loki/default.nix) and [`promtail`](https://github.com/NixOS/nixpkgs/blob/73de017ef2d18a04ac4bfd0c02650007ccb31c2a/pkgs/servers/monitoring/loki/promtail.nix) do this, just for reference :)
