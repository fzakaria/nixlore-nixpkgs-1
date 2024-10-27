From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Enable systemd-machine-id-commit.service
Date: Sun, 27 Oct 2024 18:14:15 +0000
Message-ID: <351151.c2440123733@nixpkgs.nixlore.dev>
In-Reply-To: <351151@nixpkgs.nixlore.dev>
References: <351151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351151#issuecomment-2440123733
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to add, this works with `/etc/machine-id` being a symlink to `/state/etc/machine-id`. It does not work with a bind-mounted file
