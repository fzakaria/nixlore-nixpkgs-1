From: "KSJ2000" <KSJ2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spider: init at 2.33.11
Date: Tue, 18 Mar 2025 15:21:31 +0000
Message-ID: <389848.c2733649999@nixpkgs.nixlore.dev>
In-Reply-To: <389848@nixpkgs.nixlore.dev>
References: <389848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389848#issuecomment-2733649999
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not enough to add `trusted-users` to `/etc/nix/nix.conf` which is what I also tried. You need to reboot the system too, for it to take effect.

The weird thing is that even ofborg doesn't have the sandbox enabled since it built the package just fine:
https://logs.ofborg.org/?attempt_id=e8be082e-62ad-4f9d-967e-685b7981679f&key=nixos%2Fnixpkgs.389848
https://logs.ofborg.org/?attempt_id=0713a389-e2b8-443b-9467-3360a302d548&key=nixos%2Fnixpkgs.389848
