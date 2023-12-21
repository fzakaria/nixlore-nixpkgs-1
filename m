From: "varris1" <varris1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 32-bit Source games do not launch properly
Date: Thu, 21 Dec 2023 17:23:34 +0000
Message-ID: <271483.c1866678778@nixpkgs.nixlore.dev>
In-Reply-To: <271483@nixpkgs.nixlore.dev>
References: <271483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271483#issuecomment-1866678778
X-GitHub-Login: varris1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched to the override method in the meantime. Just make sure to restart Steam after the nixos-rebuild or it won't pick up the changed environment. I guess this is why a few people are not able to play TF2 still without doing my own hacky workaround.
