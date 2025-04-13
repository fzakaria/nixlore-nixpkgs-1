From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conduwuit: mark as EOL, nixos/conduwuit: remove
Date: Sun, 13 Apr 2025 15:42:52 +0000
Message-ID: <397902.c2800002932@nixpkgs.nixlore.dev>
In-Reply-To: <397902@nixpkgs.nixlore.dev>
References: <397902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397902#issuecomment-2800002932
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a last remark, the package will be removed towards NixOS 25.11, so unstable users have until September/October to fully migrate away (or vendor the package definition into their system config), but it will be available on NixOS 25.05 for its full lifecycle, although behind the security warning.
