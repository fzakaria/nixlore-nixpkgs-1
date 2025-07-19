From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Sat, 19 Jul 2025 08:14:06 +0000
Message-ID: <412029.c3092146467@nixpkgs.nixlore.dev>
In-Reply-To: <412029@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#issuecomment-3092146467
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that we agree that KDL would belong in the non-nix representable category

now, the format `jsonkdl` expects that the `node` function here converts to is just json/nix, meaning we can represent it as such - tho it may be more verbose than using the helper functions here.

to qualify your statement then, would it be closer maybe to say the challenges lie in merging specifically?
