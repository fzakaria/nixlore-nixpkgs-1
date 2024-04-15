From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: remove `python` from dependencies
Date: Mon, 15 Apr 2024 20:26:39 +0000
Message-ID: <304313.c2057744948@nixpkgs.nixlore.dev>
In-Reply-To: <304313@nixpkgs.nixlore.dev>
References: <304313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304313#issuecomment-2057744948
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have many reverse dependencies for fish? Because on my system it builds pretty fast and doesn't really have any reverse dependencies. 

So you could also just override it in your home manager profile without needing to change this for all nixpkgs users.
