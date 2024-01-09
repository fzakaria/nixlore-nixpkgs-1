From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Systemd: cosmetic modifications
Date: Tue, 09 Jan 2024 17:51:57 +0000
Message-ID: <271085.c1883521353@nixpkgs.nixlore.dev>
In-Reply-To: <271085@nixpkgs.nixlore.dev>
References: <271085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271085#issuecomment-1883521353
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indeed it makes the things way easier in the future: changing a `mesonBool` to `mesonEnable` is easier than changing a cryptic `=true` to `=enabled`.

Yes that's certainly true but that's not my issue with it. This work has already been done in the other PR. All the options are already correctly converted. Reconciling this betweens the PRs feels like a lot of lost effort.
