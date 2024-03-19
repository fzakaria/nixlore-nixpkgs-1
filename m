From: "pks-t" <pks-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: fix build without cava support
Date: Tue, 19 Mar 2024 15:44:44 +0000
Message-ID: <296865.c2007535092@nixpkgs.nixlore.dev>
In-Reply-To: <296865@nixpkgs.nixlore.dev>
References: <296865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296865#issuecomment-2007535092
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see it now. Wireplumber was upgraded to v0.5 in 7cf4cfa8fe18f887dae60030d3bd17d43e8cc843, which has only been merged to `master` yesterday. So that upgrade breaks Waybar. This was fixed later via 49f83b701e7939079c529f378c79fa8544f4db72.
