From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dnsmasq : warning: interface enp193s0f3u1 does not currently exist but the interface is shown in ip a output
Date: Mon, 09 Sep 2024 22:02:38 +0000
Message-ID: <340870.c2339232817@nixpkgs.nixlore.dev>
In-Reply-To: <340870@nixpkgs.nixlore.dev>
References: <340870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340870#issuecomment-2339232817
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that some of the systemd hardening is hiding the interface but I'm not sure that is right since no one has ever run into this issue before most likely
