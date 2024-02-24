From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CDI: Add `mount-nvidia-binaries` and `mount-nvidia-docker-1-directories` options
Date: Sat, 24 Feb 2024 10:15:22 +0000
Message-ID: <290979.c1962319341@nixpkgs.nixlore.dev>
In-Reply-To: <290979@nixpkgs.nixlore.dev>
References: <290979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290979#issuecomment-1962319341
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If they actually enforce that these paths exist, they are broken:) If they were not broken, their `LD_LIBRARY_PATH` would be a no-op and you'd not get an error because the `ld.so` would still look up the `ld.so.cache`
