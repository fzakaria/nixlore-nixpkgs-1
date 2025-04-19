From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xone: enable xpad-noone by default
Date: Sat, 19 Apr 2025 10:52:55 +0000
Message-ID: <396794.c2816656827@nixpkgs.nixlore.dev>
In-Reply-To: <396794@nixpkgs.nixlore.dev>
References: <396794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396794#issuecomment-2816656827
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this makes sense. Considering xpad is normally enabled, and enabling xone disables it, its behaviour the end user does not expect - why did enabling xone mess with their other controllers?
