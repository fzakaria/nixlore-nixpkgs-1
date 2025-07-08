From: "hey2022" <hey2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/clash-verge: clash-verge.service exits immediately
Date: Tue, 08 Jul 2025 13:28:19 +0000
Message-ID: <420460.c3048975730@nixpkgs.nixlore.dev>
In-Reply-To: <420460@nixpkgs.nixlore.dev>
References: <420460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420460#issuecomment-3048975730
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if its related but `sudo clash-verge-service` makes it so tun mode can be turned on in clash-verge but even so tun mode is broken. As in no traffic is able to pass through the tunnel and my whole system's internet will be broken if its on. I'm not sure if its an NixOS issue or upstream issue but tun mode is broken on all my NixOS machines with both `sudo clash-verge-service` and my unhardened clash-verge service.

I've tried fixing it for a while but to no avail, @Bot-wxt1221 do you have this problem, any thoughts?
