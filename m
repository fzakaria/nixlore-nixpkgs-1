From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ananicy: fix eval when hardened kernel is used with ananicy-cpp
Date: Tue, 03 Dec 2024 13:35:55 +0000
Message-ID: <361172.c2514576845@nixpkgs.nixlore.dev>
In-Reply-To: <361172@nixpkgs.nixlore.dev>
References: <361172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361172#issuecomment-2514576845
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @MrQubo [JohnRTitor/nix-conf@d5b1cfa](https://github.com/JohnRTitor/nix-conf/commit/d5b1cfa026137cb16637cf82e4e39e33d542560e) you can test it like this . I have seen your tracefs solution (but I should probably ask @Artturin as I don't know much about it). I would prefer getting this fix merged first.

I'm using channels though. I just replaced whole `nixos` channel and rebuilt my own configuration.

But thanks for the idea of just importing one module, as replacing whole channel sometimes breaks other parts of configuration (especially because my configuration is for stable channel).
