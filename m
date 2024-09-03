From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 1.46.1 -> 1.47.0
Date: Tue, 03 Sep 2024 14:22:11 +0000
Message-ID: <336919.c2326658950@nixpkgs.nixlore.dev>
In-Reply-To: <336919@nixpkgs.nixlore.dev>
References: <336919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336919#issuecomment-2326658950
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`changefinder` was also dropped: https://github.com/netdata/netdata/pull/18370
I believe it was added only because of netdata, and used only here: https://github.com/NixOS/nixpkgs/blob/3736dd89d4c831157739051315be405e87ed9249/nixos/modules/services/monitoring/netdata.nix#L221
But I don't know what is the process of removing something from nixpkgs. Probably it's better to do in a separate PR.
