From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jellyseerr 1.9.2 crashes complaining about uv_os_homedir
Date: Thu, 11 Dec 2025 03:32:54 +0000
Message-ID: <325343.c3639916289@nixpkgs.nixlore.dev>
In-Reply-To: <325343@nixpkgs.nixlore.dev>
References: <325343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325343#issuecomment-3639916289
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone else who lands here, I ran into this with jellyseerr + Maroka-chan/VPN-Confinement. Basically, an unfortunate interaction between the default systemd hardening of the service and  and the additional restriction that `/run/nscd` is inaccessible. See https://github.com/Maroka-chan/VPN-Confinement/issues/36 for details.
