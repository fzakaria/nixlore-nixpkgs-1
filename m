From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wstunnel: 9.6.2 -> 9.7.0
Date: Thu, 13 Jun 2024 09:08:09 +0000
Message-ID: <319516.c2165072523@nixpkgs.nixlore.dev>
In-Reply-To: <319516@nixpkgs.nixlore.dev>
References: <319516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319516#issuecomment-2165072523
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I should've searched for that first!

Yeah, as noted there, if the old package doesn't build anymore, we can probably just hijack the name.

I will have a look at the module, to bring it up to date with the rust version. A NixOS test would've been really nice for this, maybe we can work on adding that too.
