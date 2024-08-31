From: "howyay" <howyay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/clash-verge: add cfg.serviceMode
Date: Sat, 31 Aug 2024 08:34:23 +0000
Message-ID: <309868.c2322829067@nixpkgs.nixlore.dev>
In-Reply-To: <309868@nixpkgs.nixlore.dev>
References: <309868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309868#issuecomment-2322829067
X-GitHub-Login: howyay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this needs `systemd.services.clash-verge-service.wantedBy = ["multi-user.target"]` for the service to be correctly started on boot?
