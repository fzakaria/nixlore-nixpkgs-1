From: "xinyifly" <xinyifly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager keep 100% CPU usage after upgraded to 23.11
Date: Sat, 03 Feb 2024 07:25:39 +0000
Message-ID: <278005.c1925194145@nixpkgs.nixlore.dev>
In-Reply-To: <278005@nixpkgs.nixlore.dev>
References: <278005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278005#issuecomment-1925194145
X-GitHub-Login: xinyifly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that NetworkManger goes up 100% CPU usage once a program using a TUN device is running.
Either I started tailscaled or Clash Meta.

Another probably related information:
https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/merge_requests/1756
`connectivity: Make curl timeout callback non-repeating.`
