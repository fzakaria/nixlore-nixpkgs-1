From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not nixos-install a system with `system.etc.overlay.enable = true`
Date: Thu, 13 Jun 2024 10:28:01 +0000
Message-ID: <319533.c2165253372@nixpkgs.nixlore.dev>
In-Reply-To: <319533@nixpkgs.nixlore.dev>
References: <319533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319533#issuecomment-2165253372
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be that the `overlay` kernel module is not loaded?
