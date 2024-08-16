From: "hrenard" <hrenard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: userspace networking DNS broken when network has dns_enabled=true
Date: Fri, 16 Aug 2024 13:44:05 +0000
Message-ID: <290281.c2293539730@nixpkgs.nixlore.dev>
In-Reply-To: <290281@nixpkgs.nixlore.dev>
References: <290281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290281#issuecomment-2293539730
X-GitHub-Login: hrenard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've hit this issue after enabling `networking.useNetworkd`. I guess aardvark have trouble connecting to systemd's dns server. 

What is your network/dns setup @acuteaura ?
