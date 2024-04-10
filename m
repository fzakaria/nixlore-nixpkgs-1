From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: include fonts from system
Date: Wed, 10 Apr 2024 01:36:32 +0000
Message-ID: <302862.c2046302983@nixpkgs.nixlore.dev>
In-Reply-To: <302862@nixpkgs.nixlore.dev>
References: <302862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302862#issuecomment-2046302983
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think something is better than nothing though.

I strongly disagree, I would simply document the `extraPkgs` arg instead of using something like this. Some fonts are unreadable if used by Steam, we cannot have Steam randomly just pick a font
